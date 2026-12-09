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
/proc/playsound(atom/source, soundin, vol as num, vary, extrarange as num, falloff_exponent = SOUND_FALLOFF_EXPONENT, frequency = null, channel = 0, pressure_affected = TRUE, ignore_walls = TRUE, falloff_distance = SOUND_DEFAULT_FALLOFF_DISTANCE, use_reverb = TRUE, datum/preference/numeric/volume/volume_preference = null, min_volume = 3, acoustic_profile, list/precomputed_listeners = null, use_precomputed_listeners = FALSE)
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

	//allocate a channel if necessary now so its the same for everyone
	channel = channel || SSsounds.random_available_channel()

	var/sound/S = isdatum(soundin) ? soundin : sound(get_sfx(soundin))
	var/maxdistance = SOUND_RANGE + extrarange
	var/datum/acoustic_event_profile/event_profile = GLOB.acoustic_system.get_event_profile(acoustic_profile)
	var/acoustic_maxdistance = maxdistance * (event_profile ? event_profile.range_multiplier : 1)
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
			transmissions_by_turf = list()
			acoustic_distances_by_turf = list()
			GLOB.acoustic_system.get_transmission(turf_source, null, acoustic_maxdistance, null, transmissions_by_turf, acoustic_distances_by_turf, event_profile, target_turfs)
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

	for(var/mob/listening_mob in listeners)//had nulls sneak in here, hence the typecheck
		var/turf/mob_turf = get_turf(listening_mob)
		if(!mob_turf)
			continue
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
			listening_mob.playsound_local(turf_source, soundin, vol, vary, frequency, falloff_exponent, channel, pressure_affected, S, acoustic_maxdistance, falloff_distance, 1, use_reverb, volume_preference, 5, acoustic_profile, transmission, route_distance)
		else if(get_dist_euclidean(mob_turf, turf_source) <= maxdistance)
			// Preserve the legacy path for sounds that do not opt into acoustics.
			listening_mob.playsound_local(turf_source, soundin, vol, vary, frequency, falloff_exponent, channel, pressure_affected, S, maxdistance, falloff_distance, 1, use_reverb, volume_preference)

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
/mob/proc/playsound_local(turf/turf_source, soundin, vol as num, vary, frequency, falloff_exponent = SOUND_FALLOFF_EXPONENT, channel = 0, pressure_affected = TRUE, sound/sound_to_use, max_distance, falloff_distance = SOUND_DEFAULT_FALLOFF_DISTANCE, distance_multiplier = 1, use_reverb = TRUE, datum/preference/numeric/volume/volume_preference = null, min_volume = 5, acoustic_profile, list/acoustic_transmission, acoustic_distance)
	if(!client || HAS_TRAIT(src, TRAIT_DEAF))
		return

	if(!sound_to_use)
		sound_to_use = sound(get_sfx(soundin))
	// Acoustic events make new per-listener sample, gain, and reverb edits. Keep those
	// edits isolated; ordinary sounds retain their established shared-datum path.
	if(acoustic_profile)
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
	var/datum/acoustic_room_profile/room_profile

	if(isturf(turf_source))
		var/turf/turf_loc = get_turf(src)
		if(acoustic_profile)
			room_profile = GLOB.acoustic_system.get_room_profile(turf_loc)

		// Keep physical spacing for direction and atmosphere, but use the traveled route
		// for acoustic loudness and authored near/mid/far sample selection.
		var/geometric_distance = get_dist_euclidean(turf_loc, turf_source) * distance_multiplier
		distance = !isnull(acoustic_distance) ? acoustic_distance * distance_multiplier : geometric_distance
		if(acoustic_profile)
			var/distance_sound = GLOB.acoustic_system.get_event_sound(acoustic_profile, distance, turf_loc, acoustic_transmission)
			if(distance_sound)
				sound_to_use.file = distance_sound
			distance_level_gain = GLOB.acoustic_system.get_distance_level_gain(acoustic_profile, distance)

		if(max_distance) //If theres no max_distance we're not a 3D sound, so no falloff.
			sound_to_use.volume -= CALCULATE_SOUND_VOLUME_RATIO(vol, distance, max_distance, falloff_distance, falloff_exponent) * (vol - min_volume)
		sound_to_use.volume *= distance_level_gain
		if(acoustic_profile && acoustic_transmission)
			sound_to_use.volume *= GLOB.acoustic_system.get_event_gain(acoustic_profile, acoustic_transmission, turf_source, turf_loc)

		if(pressure_affected)
			//Atmosphere affects sound
			var/pressure_factor = 1
			var/datum/gas_mixture/hearer_env = turf_loc.return_air()
			var/datum/gas_mixture/source_env = turf_source.return_air()

			if(hearer_env && source_env)
				var/pressure = min(hearer_env.return_pressure(), source_env.return_pressure())
				if(pressure < ONE_ATMOSPHERE)
					pressure_factor = max((pressure - SOUND_MINIMUM_PRESSURE)/(ONE_ATMOSPHERE - SOUND_MINIMUM_PRESSURE), 0)
			else //space
				pressure_factor = 0

			if(geometric_distance <= 1)
				pressure_factor = max(pressure_factor, 0.15) //touching the source of the sound

			sound_to_use.volume *= pressure_factor
			//End Atmosphere affecting sound

		var/dx = turf_source.x - turf_loc.x // Hearing from the right/left
		sound_to_use.x = dx * distance_multiplier
		var/dz = turf_source.y - turf_loc.y // Hearing from infront/behind
		sound_to_use.z = dz * distance_multiplier
		var/dy = (turf_source.z - turf_loc.z) * 5 * distance_multiplier // Hearing from  above / below, multiplied by 5 because we assume height is further along coords.
		sound_to_use.y = dy

		sound_to_use.falloff = max_distance || 1 //use max_distance, else just use 1 as we are a direct sound so falloff isnt relevant.

		// Sounds can't have their own environment. A sound's environment will be:
		// 1. the mob's
		// 2. the area's (defaults to SOUND_ENVRIONMENT_NONE)
		if(sound_environment_override != SOUND_ENVIRONMENT_NONE)
			sound_to_use.environment = sound_environment_override
		else if(room_profile)
			sound_to_use.environment = room_profile.custom_sound_environment ? room_profile.custom_sound_environment.Copy() : room_profile.sound_environment
		else
			var/area/A = get_area(src)
			sound_to_use.environment = A.sound_environment

		if(!use_reverb || sound_to_use.environment == SOUND_ENVIRONMENT_NONE)
			sound_to_use.echo ||= new /list(18)
			sound_to_use.echo[3] = -10000
			sound_to_use.echo[4] = -10000

	// Apply user-specific volume modifier, if necessary
	if(ispath(volume_preference) && client.prefs)
		var/client_volume_modifier = client.prefs.read_preference(volume_preference)
		sound_to_use.volume *= (client_volume_modifier / 100)
		if(sound_to_use.volume < 0.1)
			return FALSE

	if(HAS_TRAIT(src, TRAIT_SOUND_DEBUGGED))
		to_chat(src, span_admin("Max Range-[max_distance] Distance-[distance] Vol-[round(sound_to_use.volume, 0.01)] Sound-[sound_to_use.file]"))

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
	return sfx?.return_sfx() || soundin


/**
 * Creates a soundtoken datum (a sound that updates for movement).
 * allowed_listeners is an optional list of mobs that are the only ones that can hear this sound ever.
 * sound_length is an optional length of the sound. Things like TTS need to pass this since we can't dynamically grab the length in that case.
 */
/proc/playsoundtoken(atom/source, soundin, volume, range, falloff_exponent = SOUND_FALLOFF_EXPONENT, falloff_distance = SOUND_DEFAULT_FALLOFF_DISTANCE, allowed_listeners, sound_length)
	return new /datum/sound_token(source, soundin, range, volume, falloff_exponent, falloff_distance, allowed_listeners, sound_length, _delete_on_end = TRUE)
