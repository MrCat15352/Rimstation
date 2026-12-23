// Per-client reverb transition state. BYOND applies sound.environment per sound datum,
// so each listener needs an independent response history.
/client
	var/list/acoustic_reverb_transition_state

/// Returns client mobs from a bounded turf region. Used only for generated maps,
/// whose freshly reserved turfs may not yet be represented in the spatial index.
/proc/get_generated_map_sound_listeners(turf/center_turf, listener_range)
	if(!center_turf)
		return
	. = list()
	for(var/turf/candidate_turf in range(listener_range, center_turf))
		if(get_dist(center_turf, candidate_turf) > listener_range)
			continue
		for(var/atom/movable/holder as anything in candidate_turf)
			var/list/client_mobs = holder.important_recursive_contents?[RECURSIVE_CONTENTS_CLIENT_MOBS]
			if(client_mobs)
				. |= client_mobs

/// Collects one range-bounded listener superset for layered acoustic events such as gun reports and tails.
/// The caller supplies the largest acoustic range required by any layer. Each playsound call still
/// applies its own propagation map and maximum distance, so this only shares spatial discovery.
/proc/get_acoustic_sound_listener_candidates(turf/turf_source, listener_range)
	if(!turf_source)
		return list()
	var/datum/acoustic_system/acoustic_system = GLOB.acoustic_system
	// NPCs commonly fire repeatedly from fixed positions while no player is nearby.
	// Cache only confirmed-empty queries; positive results are always freshly discovered.
	// Client movement/login and geometry mutations invalidate these entries by generation.
	if(acoustic_system?.has_cached_empty_listener_query(turf_source, listener_range))
		return list()
	var/source_z = turf_source.z
	var/list/listeners = get_hearers_in_range(listener_range, turf_source, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)
	var/turf/above_turf = GET_TURF_ABOVE(turf_source)
	var/turf/below_turf = GET_TURF_BELOW(turf_source)
	var/source_has_vertical_path = (above_turf && (turf_source.acoustic_vertical_link || above_turf.acoustic_vertical_link || istransparentturf(turf_source) || istransparentturf(above_turf))) || (below_turf && (turf_source.acoustic_vertical_link || below_turf.acoustic_vertical_link || istransparentturf(turf_source) || istransparentturf(below_turf)))
	var/list/stacked_levels = SSmapping.get_connected_levels(turf_source)
	var/source_can_reach_other_z = source_has_vertical_path || length(stacked_levels) > 1
	var/source_is_generated = turf_source.acoustic_auto_profile || (turf_source.turf_flags & RESERVATION_TURF)
	if(source_is_generated && !length(listeners))
		listeners |= get_generated_map_sound_listeners(turf_source, listener_range)
	if(source_can_reach_other_z && length(stacked_levels) > 1)
		for(var/connected_z in stacked_levels)
			if(connected_z == source_z)
				continue
			var/turf/level_origin = locate(turf_source.x, turf_source.y, connected_z)
			if(!level_origin)
				continue
			var/list/level_listeners = get_hearers_in_range(listener_range, level_origin, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)
			if(source_is_generated && !length(level_listeners))
				level_listeners = get_generated_map_sound_listeners(level_origin, listener_range)
			listeners |= level_listeners
	if(!length(listeners))
		acoustic_system?.cache_empty_listener_query(turf_source, listener_range)
	return listeners

/**
 * playsound is a proc used to play a 3D sound in a specific range. This uses SOUND_RANGE + extra_range to determine that.
 *
 * Arguments:
 * * source - Origin of sound.
 * * soundin - Either a file, or a string that can be used to get an SFX.
 * * vol - The volume of the sound, excluding falloff and pressure affection.
 * * vary - bool that determines if the sound changes pitch every time it plays.
 * * extrarange - modifier for sound range. This gets added on top of SOUND_RANGE.
 * * falloff_exponent - Rate of falloff for the audio. Higher means quicker drop to low volume. Should generally be over 1 to indicate a quick dive to 0 rather than a slow dive.
 * * frequency - playback speed of audio.
 * * channel - The channel the sound is played at.
 * * pressure_affected - Whether or not difference in pressure affects the sound (E.g. if you can hear in space).
 * * ignore_walls - Whether or not the sound can pass through walls.
 * * falloff_distance - Distance at which falloff begins. Sound is at peak volume (in regards to falloff) aslong as it is in this range.
 * * volume_preference - Optional: Will be checked to modify the volume of the sound for each listener.
 * * min_volume - minimum volume the sound can reach at max_range.
 */
/proc/playsound(atom/source, soundin, vol as num, vary, extrarange as num, falloff_exponent = SOUND_FALLOFF_EXPONENT, frequency = null, channel = 0, pressure_affected = TRUE, ignore_walls = TRUE, falloff_distance = SOUND_DEFAULT_FALLOFF_DISTANCE, use_reverb = TRUE, datum/preference/numeric/volume/volume_preference = null, min_volume = 3, acoustic_profile, list/precomputed_listeners = null, use_precomputed_listeners = FALSE, preserve_multitile_source = FALSE, acoustic_stress_silent = FALSE)
	if(isarea(source))
		CRASH("playsound(): source is an area")

	if(islist(soundin))
		CRASH("playsound(): soundin attempted to pass a list! Consider using pick()")

	if(!soundin)
		CRASH("playsound(): no soundin passed")

	// All world sounds use acoustic transmission unless they provide a specialized event profile.
	acoustic_profile = acoustic_profile || /datum/acoustic_event_profile/world_sound

	var/turf/turf_source = get_turf(source)
	if (!turf_source)
		return

	var/datum/acoustic_system/stress_system = GLOB.acoustic_system
	var/measure_stress_event = stress_system && stress_system.acoustic_stress_test_active && stress_system.acoustic_stress_test_injected_event
	var/stress_event_starting_tick_usage = measure_stress_event ? TICK_USAGE : 0
	var/stress_successful_deliveries = 0
	var/effective_minimum_volume = acoustic_stress_silent ? 0 : 5

	//allocate a channel if necessary now so its the same for everyone
	channel = channel || SSsounds.random_available_channel()

	var/sound/S = isdatum(soundin) ? soundin : sound(get_sfx(soundin))
	var/maxdistance = SOUND_RANGE + extrarange
	var/datum/acoustic_event_profile/event_profile = GLOB.acoustic_system.get_event_profile(acoustic_profile)
	// Extend routine/local sounds without expanding the already optimized full-graph
	// gunfire/explosion search radius and its associated listener workload.
	var/acoustic_hearing_extension = event_profile && !event_profile.use_full_propagation ? GLOB.acoustic_system.hearing_range_multiplier : 1
	var/acoustic_maxdistance = maxdistance * (event_profile ? event_profile.range_multiplier : 1) * acoustic_hearing_extension
	var/source_z = turf_source.z

	if (falloff_distance >= maxdistance)
		CRASH("playsound(): falloff_distance is equal to or higher than maxdistance! Bump up extrarange or reduce the falloff_distance.")

	if(vary && !frequency)
		frequency = get_rand_frequency() // skips us having to do it per-sound later. should just make this a macro tbh

	var/list/listeners
	var/turf/above_turf = GET_TURF_ABOVE(turf_source)
	var/turf/below_turf = GET_TURF_BELOW(turf_source)
	var/source_has_vertical_path = (above_turf && (turf_source.acoustic_vertical_link || above_turf.acoustic_vertical_link || istransparentturf(turf_source) || istransparentturf(above_turf))) || (below_turf && (turf_source.acoustic_vertical_link || below_turf.acoustic_vertical_link || istransparentturf(turf_source) || istransparentturf(below_turf)))
	var/list/stacked_levels = SSmapping.get_connected_levels(turf_source)
	var/source_can_reach_other_z = source_has_vertical_path || length(stacked_levels) > 1
	var/source_is_generated = turf_source.acoustic_auto_profile || (turf_source.turf_flags & RESERVATION_TURF)

	if(use_precomputed_listeners)
		listeners = precomputed_listeners
	else
		if(acoustic_profile)
			listeners = get_hearers_in_range(acoustic_maxdistance, turf_source, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)
		else if(ignore_walls)
			listeners = get_hearers_in_range(maxdistance, turf_source, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)
			if(above_turf && istransparentturf(above_turf))
				listeners += get_hearers_in_range(maxdistance, above_turf, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)

			if(below_turf && istransparentturf(turf_source))
				listeners += get_hearers_in_range(maxdistance, below_turf, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)

		else //legacy non-acoustic sound path
			listeners = get_hearers_in_view(acoustic_maxdistance, turf_source, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)

			if(above_turf && istransparentturf(above_turf))
				listeners += get_hearers_in_view(acoustic_maxdistance, above_turf, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)

			if(below_turf && istransparentturf(turf_source))
				listeners += get_hearers_in_view(acoustic_maxdistance, below_turf, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)
			for(var/mob/listening_ghost as anything in SSmobs.dead_players_by_zlevel[source_z])
				listeners += listening_ghost

		// Listener recovery always uses the spatial grid and remains range-bounded. For
		// connected z-levels, query around the same coordinates on each reachable level.
		if(acoustic_profile && source_is_generated && !length(listeners))
			listeners |= get_generated_map_sound_listeners(turf_source, acoustic_maxdistance)
		if(acoustic_profile && source_can_reach_other_z && length(stacked_levels) > 1)
			for(var/connected_z in stacked_levels)
				if(connected_z == source_z)
					continue
				var/turf/level_origin = locate(turf_source.x, turf_source.y, connected_z)
				if(level_origin)
					var/list/level_listeners = get_hearers_in_range(acoustic_maxdistance, level_origin, RECURSIVE_CONTENTS_CLIENT_MOBS, TRUE)
					if(source_is_generated && !length(level_listeners))
						level_listeners = get_generated_map_sound_listeners(level_origin, acoustic_maxdistance)
					listeners |= level_listeners
	var/list/transmissions_by_turf
	var/list/acoustic_distances_by_turf
	var/use_full_propagation = event_profile && event_profile.use_full_propagation
	var/has_cross_z_listener = FALSE
	if(acoustic_profile && source_can_reach_other_z)
		for(var/mob/vertical_listener as anything in listeners)
			var/turf/vertical_turf = get_turf(vertical_listener)
			if(vertical_turf && vertical_turf.z != source_z)
				use_full_propagation = TRUE
				has_cross_z_listener = TRUE
				break
	if(acoustic_profile && use_full_propagation && length(listeners))
		// Gunshots already provide a shared listener superset. On a single z-level,
		// calculate only the propagation results needed by those listeners instead
		// of expanding the complete audible region. Cross-z events retain the full
		// snapshot path because vertical connectivity can produce non-local routes.
		var/list/target_turfs
		if(use_precomputed_listeners && !has_cross_z_listener)
			target_turfs = list()
			for(var/mob/target_listener as anything in listeners)
				var/turf/target_turf = get_turf(target_listener)
				if(!target_turf || target_turf.z != source_z || target_turfs[target_turf])
					continue
				// Euclidean distance is a lower bound on any traversable route. Targets
				// outside it cannot be reached within this profile's distance budget.
				if(get_dist_euclidean(turf_source, target_turf) > acoustic_maxdistance)
					continue
				target_turfs[target_turf] = TRUE
		if(length(target_turfs))
			// Cache the listener-directed result under the exact target-turf set. The first
			// shot retains targeted early termination; repeat shots with the same listener
			// layout reuse that partial map instead of rerunning the graph search or forcing
			// a more expensive full-region snapshot.
			var/list/propagation_snapshot = GLOB.acoustic_system.get_transmission_snapshot(turf_source, acoustic_maxdistance, event_profile, target_turfs)
			transmissions_by_turf = propagation_snapshot["transmission"]
			acoustic_distances_by_turf = propagation_snapshot["distance"]
		else if(use_precomputed_listeners && !has_cross_z_listener)
			// Every candidate listener was outside the acoustic range's Euclidean lower
			// bound. No route can make those listeners reachable, so do not fall back to
			// an expensive full-region snapshot that cannot produce a playback recipient.
			transmissions_by_turf = list()
			acoustic_distances_by_turf = list()
			GLOB.acoustic_system.transmission_targeted_empty_skips++
		else
			var/list/propagation_snapshot = GLOB.acoustic_system.get_transmission_snapshot(turf_source, acoustic_maxdistance, acoustic_profile)
			transmissions_by_turf = propagation_snapshot["transmission"]
			acoustic_distances_by_turf = propagation_snapshot["distance"]

	for(var/mob/listening_mob in listeners)
		// Typed list iteration does not guarantee every runtime entry is a live mob.
		// Listener candidates can become stale between discovery and delivery.
		if(!istype(listening_mob) || QDELETED(listening_mob))
			continue
		var/turf/mob_turf = get_turf(listening_mob)
		if(!mob_turf)
			continue
		var/delivery_succeeded = FALSE
		if(acoustic_profile)
			var/list/transmission
			var/route_distance
			if(use_full_propagation)
				transmission = transmissions_by_turf[mob_turf]
				route_distance = acoustic_distances_by_turf[mob_turf]
			else
				var/list/cached_direct_result = transmissions_by_turf ? transmissions_by_turf[mob_turf] : null
				if(cached_direct_result)
					transmission = cached_direct_result
					route_distance = acoustic_distances_by_turf[mob_turf]
				else
					var/list/direct_distance_out = list()
					transmission = GLOB.acoustic_system.get_direct_transmission(turf_source, mob_turf, direct_distance_out)
					if(length(direct_distance_out))
						route_distance = direct_distance_out[1]
					if(!transmissions_by_turf)
						transmissions_by_turf = list()
						acoustic_distances_by_turf = list()
					transmissions_by_turf[mob_turf] = transmission
					acoustic_distances_by_turf[mob_turf] = route_distance
			if(!transmission || isnull(route_distance) || route_distance > acoustic_maxdistance)
				continue
			delivery_succeeded = GLOB.acoustic_system.get_host_adapter().play_local_sound(listening_mob, turf_source, soundin, vol, vary, frequency, falloff_exponent, channel, pressure_affected, S, acoustic_maxdistance, falloff_distance, 1, use_reverb, volume_preference, effective_minimum_volume, acoustic_profile, transmission, route_distance, preserve_multitile_source)
		else if(get_dist_euclidean(mob_turf, turf_source) <= maxdistance)
			// Preserve the legacy path for sounds that do not opt into acoustics.
			delivery_succeeded = GLOB.acoustic_system.get_host_adapter().play_local_sound(listening_mob, turf_source, soundin, vol, vary, frequency, falloff_exponent, channel, pressure_affected, S, maxdistance, falloff_distance, 1, use_reverb, volume_preference, effective_minimum_volume, null, null, null, preserve_multitile_source)
		if(measure_stress_event && delivery_succeeded)
			stress_successful_deliveries++

	if(measure_stress_event)
		var/event_cpu_ms = max(0, TICK_USAGE_TO_MS(stress_event_starting_tick_usage))
		stress_system.acoustic_stress_test_events++
		stress_system.acoustic_stress_test_listener_candidates += length(listeners)
		stress_system.acoustic_stress_test_successful_deliveries += stress_successful_deliveries
		stress_system.acoustic_stress_test_event_cpu_ms_total += event_cpu_ms
		stress_system.acoustic_stress_test_event_cpu_ms_peak = max(stress_system.acoustic_stress_test_event_cpu_ms_peak, event_cpu_ms)

	return listeners

/**
 * Plays a sound with a specific point of origin for src mob
 * Affected by pressure, distance, terrain and environment (see arguments)
 *
 * Arguments:
 * * turf_source - The turf our sound originates from, if this is not a turf, the sound is played with no spatial audio
 * * soundin - Either a file, or a string that can be used to get an SFX.
 * * vol - The volume of the sound, excluding falloff and pressure affection.
 * * vary - bool that determines if the sound changes pitch every time it plays.
 * * frequency - playback speed of audio.
 * * falloff_exponent - Rate of falloff for the audio. Higher means quicker drop to low volume. Should generally be over 1 to indicate a quick dive to 0 rather than a slow dive.
 * * channel - Optional: The channel the sound is played at.
 * * pressure_affected - bool Whether or not difference in pressure affects the sound (E.g. if you can hear in space).
 * * sound_to_use - Optional: Will default to soundin when absent
 * * max_distance - number, determines the maximum distance of our sound
 * * falloff_distance - Distance at which falloff begins. Sound is at peak volume (in regards to falloff) aslong as it is in this range.
 * * distance_multiplier - Default 1, multiplies the maximum distance of our sound
 * * use_reverb - bool default TRUE, determines if our sound has reverb
 * * volume_preference - Optional: Will be checked to modify the volume of the sound.
 * * min_volume - minimum volume the sound can reach at max_range.
 */
/mob/proc/playsound_local(turf/turf_source, soundin, vol as num, vary, frequency, falloff_exponent = SOUND_FALLOFF_EXPONENT, channel = 0, pressure_affected = TRUE, sound/sound_to_use, max_distance, falloff_distance = SOUND_DEFAULT_FALLOFF_DISTANCE, distance_multiplier = 1, use_reverb = TRUE, datum/preference/numeric/volume/volume_preference = null, min_volume = 5, acoustic_profile, list/acoustic_transmission, acoustic_distance, preserve_multitile_source = FALSE)
	if(!client || HAS_TRAIT(src, TRAIT_DEAF))
		return

	var/received_sound_datum = !!sound_to_use
	if(!sound_to_use)
		sound_to_use = sound(get_sfx(soundin))
	// Acoustic events and room environments both make per-listener edits. BYOND's
	// sound.environment is listener-specific, so every spatial sound using room
	// acoustics needs its own datum even when it has no authored acoustic event profile.
	// Otherwise one listener can overwrite the environment used by another listener.
	if(acoustic_profile || (isturf(turf_source) && use_reverb) || isdatum(soundin) || received_sound_datum)
		sound_to_use = clone_sound_datum(sound_to_use)

	sound_to_use.wait = 0 //No queue
	sound_to_use.channel = channel || SSsounds.random_available_channel()
	sound_to_use.volume = vol

	if(vary)
		if(frequency)
			sound_to_use.frequency = frequency
		else
			sound_to_use.frequency = get_rand_frequency()

	var/distance = 0
	var/distance_level_gain = 1
	var/distance_falloff_gain = 1
	var/acoustic_transmission_gain = 1
	var/pressure_gain = 1
	var/datum/acoustic_room_profile/room_profile
	var/datum/acoustic_room_profile/source_room_profile
	var/list/reverb_mix_diagnostics = list()

	if(isturf(turf_source))
		var/turf/turf_loc = get_turf(src)
		var/obj/machinery/door/source_door = get_acoustic_door_on_turf(turf_source)
		// A multi-tile door can emit from either its machinery turf or its filler turf.
		// Normalize both to the machinery anchor before distance, route, pressure, and
		// directional calculations; the half-tile offset below then places the source
		// at the centre of the complete footprint exactly once.
		var/turf/acoustic_source_turf = (source_door && !preserve_multitile_source) ? get_turf(source_door) : turf_source
		// Resolve the listener's room independently from authored event processing.
		// Room reverb is a property of where the listener stands, not whether the
		// particular sound has a distance-tier/transmission profile.
		if(use_reverb)
			room_profile = GLOB.acoustic_system.get_room_profile(turf_loc)
		if(acoustic_profile)
			if(source_door || turf_source.acoustic_portal_boundary)
				source_room_profile = GLOB.acoustic_system.get_portal_endpoint_profile_for_listener(acoustic_source_turf, turf_loc)
			source_room_profile ||= GLOB.acoustic_system.get_room_profile(acoustic_source_turf)

		// Keep physical spacing for direction and atmosphere, but use the traveled route
		// for acoustic loudness and authored near/mid/far sample selection.
		var/geometric_distance = get_dist_euclidean(turf_loc, acoustic_source_turf) * distance_multiplier
		distance = !isnull(acoustic_distance) ? acoustic_distance * distance_multiplier : geometric_distance
		if(acoustic_profile)
			var/distance_sound = GLOB.acoustic_system.get_event_sound(acoustic_profile, distance, turf_loc, acoustic_transmission)
			if(distance_sound)
				sound_to_use.file = distance_sound
			distance_level_gain = GLOB.acoustic_system.get_distance_level_gain(acoustic_profile, distance)

		if(max_distance) //If theres no max_distance we're not a 3D sound, so no falloff.
			sound_to_use.volume -= CALCULATE_SOUND_VOLUME_RATIO(vol, distance, max_distance, falloff_distance, falloff_exponent) * (vol - min_volume)
		if(vol > 0)
			distance_falloff_gain = sound_to_use.volume / vol
		sound_to_use.volume *= distance_level_gain
		if(acoustic_profile && acoustic_transmission)
			acoustic_transmission_gain = GLOB.acoustic_system.get_event_gain(acoustic_profile, acoustic_transmission, acoustic_source_turf, turf_loc)
			sound_to_use.volume *= acoustic_transmission_gain

		if(pressure_affected)
			//Atmosphere affects sound
			var/pressure_factor = 1
			var/datum/gas_mixture/hearer_env = turf_loc.return_air()
			var/datum/gas_mixture/source_env = acoustic_source_turf.return_air()

			if(hearer_env && source_env)
				var/pressure = min(hearer_env.return_pressure(), source_env.return_pressure())
				if(pressure < ONE_ATMOSPHERE)
					pressure_factor = max((pressure - SOUND_MINIMUM_PRESSURE)/(ONE_ATMOSPHERE - SOUND_MINIMUM_PRESSURE), 0)
			else //space
				pressure_factor = 0

			if(geometric_distance <= 1)
				pressure_factor = max(pressure_factor, 0.15) //touching the source of the sound

			pressure_gain = pressure_factor
			sound_to_use.volume *= pressure_factor
			//End Atmosphere affecting sound

		var/dx = acoustic_source_turf.x - turf_loc.x // Hearing from the right/left
		var/dz = acoustic_source_turf.y - turf_loc.y // Hearing from infront/behind
		// Multi-tile airlocks occupy the primary door turf plus an adjacent filler turf.
		// Their opening/closing sound should originate from the centre of that 2x1
		// footprint, rather than sounding pinned to the anchor tile.
		if(source_door && source_door.multi_tile && source_door.filler && !preserve_multitile_source)
			switch(source_door.get_adjusted_dir(source_door.dir))
				if(NORTH)
					dz += 0.5
				if(SOUTH)
					dz -= 0.5
				if(EAST)
					dx += 0.5
				if(WEST)
					dx -= 0.5
		sound_to_use.x = dx * distance_multiplier
		sound_to_use.z = dz * distance_multiplier
		var/dy = (acoustic_source_turf.z - turf_loc.z) * 5 * distance_multiplier // Hearing from  above / below, multiplied by 5 because we assume height is further along coords.
		sound_to_use.y = dy

		sound_to_use.falloff = max_distance || 1 //use max_distance, else just use 1 as we are a direct sound so falloff isnt relevant.

		// Sounds can't have their own environment. A sound's environment will be:
		// 1. the mob's
		// 2. the area's (defaults to SOUND_ENVRIONMENT_NONE)
		if(sound_environment_override != SOUND_ENVIRONMENT_NONE)
			sound_to_use.environment = sound_environment_override
		else if(room_profile)
			// Blend neighboring room character according to both the listener's distance
			// from each portal and that portal's current acoustic openness. The blend is
			// computed for this listener position; it is not cached at compartment scope.
			var/list/listener_environment = GLOB.acoustic_system.get_listener_room_environment(turf_loc, room_profile, reverb_mix_diagnostics)
			if(islist(listener_environment) && length(listener_environment) == 23)
				var/list/smoothed_environment = GLOB.acoustic_system.get_smoothed_listener_environment(client, listener_environment, reverb_mix_diagnostics)
				if(islist(smoothed_environment) && length(smoothed_environment) == 23)
					sound_to_use.environment = smoothed_environment
				else
					sound_to_use.environment = listener_environment.Copy()
			else if(room_profile.custom_sound_environment)
				sound_to_use.environment = room_profile.custom_sound_environment.Copy()
			else
				sound_to_use.environment = room_profile.sound_environment
		else
			var/area/A = get_area(src)
			sound_to_use.environment = A.sound_environment

		if(!use_reverb || sound_to_use.environment == SOUND_ENVIRONMENT_NONE)
			// The per-sound EAX Room/RoomHF sends must be muted when reverb is disabled.
			// This list is per sound and is distinct from the listener's 23-field environment.
			sound_to_use.echo ||= new /list(18)
			sound_to_use.echo[3] = -10000
			sound_to_use.echo[4] = -10000
		else if(islist(sound_to_use.echo) && length(sound_to_use.echo) >= 4)
			// A reused /sound datum may have been played earlier with use_reverb=FALSE.
			// Do not let that old per-sound mute silently suppress this spatial event's
			// room send after its listener environment has been restored.
			if(isnum(sound_to_use.echo[3]) && sound_to_use.echo[3] <= -9999)
				sound_to_use.echo[3] = 0
			if(isnum(sound_to_use.echo[4]) && sound_to_use.echo[4] <= -9999)
				sound_to_use.echo[4] = 0

	// Apply user-specific volume modifier, if necessary
	if(ispath(volume_preference) && client && client.prefs)
		var/client_volume_modifier = client.prefs.read_preference(volume_preference)
		sound_to_use.volume *= (client_volume_modifier / 100)
		if(sound_to_use.volume < 0.1)
			return FALSE

	if(HAS_TRAIT(src, TRAIT_SOUND_DEBUGGED))
		to_chat(src, span_admin("Max Range-[max_distance] Distance-[distance] Vol-[round(sound_to_use.volume, 0.01)] Sound-[sound_to_use.file]"))
	if(client && client.acoustic_playback_trace_enabled)
		var/source_profile_name = source_room_profile ? "[source_room_profile.type]" : "none"
		var/listener_profile_name = room_profile ? "[room_profile.type]" : "none"
		var/low_transmission = acoustic_transmission && length(acoustic_transmission) >= 1 ? acoustic_transmission[1] : 1
		var/mid_transmission = acoustic_transmission && length(acoustic_transmission) >= 2 ? acoustic_transmission[2] : 1
		var/high_transmission = acoustic_transmission && length(acoustic_transmission) >= 3 ? acoustic_transmission[3] : 1
		var/event_profile_name = acoustic_profile ? "[acoustic_profile]" : "legacy"
		var/source_coordinates = turf_source ? turf_source.Admin_Coordinates_Readable() : "none"
		var/turf/listener_turf = get_turf(src)
		var/listener_coordinates = listener_turf ? listener_turf.Admin_Coordinates_Readable() : "none"
		to_chat(src, span_admin("<b>ACOUSTIC PLAYBACK TRACE</b> [sound_to_use.file] | event [event_profile_name] | source [source_coordinates] | listener [listener_coordinates]"))
		to_chat(src, span_admin("distance [round(distance, 0.1)] / max [max_distance] | authored [vol] | falloff gain [round(distance_falloff_gain, 0.01)] | tier gain [round(distance_level_gain, 0.01)] | transmission L/M/H [round(low_transmission, 0.001)]/[round(mid_transmission, 0.001)]/[round(high_transmission, 0.001)] | transmission + room gain [round(acoustic_transmission_gain, 0.001)] | final [round(sound_to_use.volume, 0.1)]"))
		var/reverb_response_description = "disabled"
		if(use_reverb)
			if(islist(sound_to_use.environment))
				var/list/final_environment = sound_to_use.environment
				reverb_response_description = "custom response; size [final_environment[1]], decay [final_environment[6]], room [final_environment[3]], late reverb [final_environment[11]]"
			else
				reverb_response_description = "preset [sound_to_use.environment]"
		var/reverb_neighbor_weight = length(reverb_mix_diagnostics) >= 1 ? reverb_mix_diagnostics[1] : 0
		var/reverb_neighbor_count = length(reverb_mix_diagnostics) >= 2 ? reverb_mix_diagnostics[2] : 0
		var/reverb_transition_progress = length(reverb_mix_diagnostics) >= 3 ? reverb_mix_diagnostics[3] : 1
		var/reverb_transition_duration = length(reverb_mix_diagnostics) >= 4 ? reverb_mix_diagnostics[4] : 0
		var/environment_is_3d_eligible = islist(sound_to_use.environment) || (isnum(sound_to_use.environment) && sound_to_use.environment >= 0)
		var/reverb_eligibility_label = environment_is_3d_eligible ? "3D environment enabled" : "environment disabled"
		var/echo_room_send = islist(sound_to_use.echo) && length(sound_to_use.echo) >= 4 ? sound_to_use.echo[3] : "default"
		var/echo_room_hf_send = islist(sound_to_use.echo) && length(sound_to_use.echo) >= 4 ? sound_to_use.echo[4] : "default"
		to_chat(src, span_admin("source room [source_profile_name] | listener room [listener_profile_name] | applied reverb [reverb_response_description] | neighboring room influence [round(reverb_neighbor_weight * 100, 0.1)]% across [reverb_neighbor_count] portal endpoints | transition [round(reverb_transition_progress * 100, 0.1)]% / [reverb_transition_duration]s | pressure gain [round(pressure_gain, 0.01)]"))
		to_chat(src, span_admin("reverb eligibility [reverb_eligibility_label] | sound XYZ [sound_to_use.x]/[sound_to_use.y]/[sound_to_use.z] | per-sound Room/RoomHF send [echo_room_send]/[echo_room_hf_send]"))

	SEND_SOUND(src, sound_to_use)
	return TRUE

/proc/sound_to_playing_players(soundin, volume = 100, vary = FALSE, frequency = 0, channel = 0, pressure_affected = FALSE, sound/S, datum/preference/numeric/volume/volume_preference = null)
	if(!S)
		S = sound(get_sfx(soundin))
	for(var/m in GLOB.player_list)
		if(ismob(m) && !isnewplayer(m))
			var/mob/M = m
			M.playsound_local(M, null, volume, vary, frequency, null, channel, pressure_affected, S, volume_preference = volume_preference)

/mob/proc/stop_sound_channel(chan)
	SEND_SOUND(src, sound(null, repeat = 0, wait = 0, channel = chan))

/mob/proc/set_sound_channel_volume(channel, volume)
	var/sound/S = sound(null, FALSE, FALSE, channel, volume)
	S.status = SOUND_UPDATE
	SEND_SOUND(src, S)

/client/proc/playtitlemusic(volume_multiplier = 1)
	set waitfor = FALSE
	UNTIL(SSticker.login_music) //wait for SSticker init to set the login music

	var/music_volume = prefs.read_preference(/datum/preference/numeric/volume/sound_lobby_volume) * volume_multiplier
	if((prefs && music_volume) && !CONFIG_GET(flag/disallow_title_music))
		SEND_SOUND(src, sound(SSticker.login_music, repeat = 0, wait = 0, volume = music_volume, channel = CHANNEL_LOBBYMUSIC)) // MAD JAMS

///get a random frequency.
/proc/get_rand_frequency()
	return rand(32000, 55000)

///get_rand_frequency but lower range.
/proc/get_rand_frequency_low_range()
	return rand(38000, 45000)

///Used to convert a SFX define into a .ogg so we can add some variance to sounds. If soundin is already a .ogg, we simply return it
/proc/get_sfx(soundin)
	soundin = get_sfx_skyrat(soundin) // SKYRAT EDIT ADDITION - This overrides the default sound effects too, so use it to modularly change a sound effect output.
	if(!istext(soundin))
		return soundin
	var/datum/sound_effect/sfx = GLOB.sfx_datum_by_key[soundin]
	if(sfx)
		return sfx.return_sfx()
	return soundin


/**
 * Creates a soundtoken datum (a sound that updates for movement).
 * allowed_listeners is an optional list of mobs that are the only ones that can hear this sound ever.
 * sound_length is an optional length of the sound. Things like TTS need to pass this since we can't dynamically grab the length in that case.
 */
/proc/playsoundtoken(atom/source, soundin, volume, range, falloff_exponent = SOUND_FALLOFF_EXPONENT, falloff_distance = SOUND_DEFAULT_FALLOFF_DISTANCE, allowed_listeners, sound_length)
	return new /datum/sound_token(source, soundin, range, volume, falloff_exponent, falloff_distance, allowed_listeners, sound_length, _delete_on_end = TRUE)
