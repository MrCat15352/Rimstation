/**
 * Acoustic rooms and events are deliberately independent of /area sound environments.
 * Maps can assign a room profile to individual turfs, and events can choose their own
 * frequency-band mix. playsound() uses this system by default for world events.
 */

/atom
	/// Optional low, mid, and high frequency transmission multipliers (0 to 1).
	var/list/acoustic_transmission

/area
	/// Optional acoustic profile for every turf in this area. Individual turfs can override it.
	var/acoustic_room_profile
	/// Opts this area into geometry, surface, and contents-based room designation.
	var/acoustic_auto_profile = FALSE

/datum/acoustic_soundbank
	/// Exact room-tail class -> authored sound asset. Missing keys intentionally produce no tail.
	var/list/room_tails = list()
	var/tail_volume = 40
	var/tail_range = 0
	var/tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_room_profile
	/// BYOND reverb environment used by sounds that opt into acoustic playback.
	var/sound_environment = SOUND_ENVIRONMENT_ROOM
	/// Optional 23-value BYOND custom reverb environment, overriding the preset above.
	var/list/custom_sound_environment
	/// Overall level adjustment contributed b8y this room for an event.
	var/room_level_gain = 1
	/// Per-tile low, mid, and high band transmission for this room's surfaces.
	var/low_band_transmission = 0.995
	var/mid_band_transmission = 0.985
	var/high_band_transmission = 0.96
	/// Perceived level bonus from reflected energy in this room.
	var/reflection_gain = 1
	/// Marks an area as acoustically outdoors for listener-side sample selection.
	var/is_open_space = FALSE
	/// Semantic tail class selected by the room. The ammunition bank must define an exact match.
	var/room_sound_tail
	var/room_sound_tail_volume = 35
	var/room_sound_tail_range = 0

/datum/acoustic_room_profile/station
	sound_environment = SOUND_AREA_STANDARD_STATION
	room_sound_tail = "middle"
	room_level_gain = 1.08
	reflection_gain = 1.15

/datum/acoustic_room_profile/general_room
	sound_environment = SOUND_ENVIRONMENT_ROOM
	room_sound_tail = "middle"
	room_level_gain = 1.05
	reflection_gain = 1.12

/datum/acoustic_room_profile/corridor
	sound_environment = SOUND_ENVIRONMENT_STONE_CORRIDOR
	room_level_gain = 1.08
	reflection_gain = 1.22
	room_sound_tail = "reflective"

/datum/acoustic_room_profile/large_hangar
	sound_environment = SOUND_ENVIRONMENT_HANGAR
	low_band_transmission = 0.998
	mid_band_transmission = 0.993
	high_band_transmission = 0.98
	room_level_gain = 1.05
	reflection_gain = 1.12
	room_sound_tail = "large"

/datum/acoustic_room_profile/small_enclosed
	sound_environment = SOUND_ENVIRONMENT_BATHROOM
	custom_sound_environment = list(5, 0.9, -650, -450, -150, 0.7, 0.75, 1, -950, 0.004, -850, 0.008, 0.15, 0, 0.25, 0, -5, 5000, 250, 0, 90, 92, 63)
	low_band_transmission = 0.99
	mid_band_transmission = 0.975
	high_band_transmission = 0.93
	room_level_gain = 1.15
	reflection_gain = 1.35
	room_sound_tail = "dull"
	room_sound_tail_volume = 35

/datum/acoustic_room_profile/open_space
	/// Assign explicitly to true outdoor areas; the legacy PARKING_LOT preset is also used indoors.
	sound_environment = SOUND_ENVIRONMENT_PLAIN
	is_open_space = TRUE
	low_band_transmission = 0.999
	mid_band_transmission = 0.999
	high_band_transmission = 0.999
	room_level_gain = 0.95
	reflection_gain = 1
	room_sound_tail = "open_space"
	room_sound_tail_volume = 28

// Geometry-derived profiles can inherit a meaningful environment from their map area.
// These profiles preserve the native BYOND preset while supplying distinct propagation data.
/datum/acoustic_room_profile/forest
	sound_environment = SOUND_ENVIRONMENT_FOREST
	room_sound_tail = "open_space"
	is_open_space = TRUE
	low_band_transmission = 0.998
	mid_band_transmission = 0.985
	high_band_transmission = 0.955
	room_level_gain = 0.93
	reflection_gain = 0.98

/datum/acoustic_room_profile/city
	sound_environment = SOUND_ENVIRONMENT_CITY
	is_open_space = TRUE
	low_band_transmission = 0.999
	mid_band_transmission = 0.994
	high_band_transmission = 0.978
	room_level_gain = 1
	reflection_gain = 1.12
	room_sound_tail = "reflective"

/datum/acoustic_room_profile/mountains
	sound_environment = SOUND_ENVIRONMENT_MOUNTAINS
	room_sound_tail = "open_space"
	is_open_space = TRUE
	low_band_transmission = 1
	mid_band_transmission = 0.999
	high_band_transmission = 0.994
	room_level_gain = 0.96
	reflection_gain = 1.08

/datum/acoustic_room_profile/alley
	sound_environment = SOUND_ENVIRONMENT_ALLEY
	is_open_space = TRUE
	low_band_transmission = 1
	mid_band_transmission = 0.998
	high_band_transmission = 0.992
	room_level_gain = 0.97
	reflection_gain = 1.04
	room_sound_tail = "reflective"

/datum/acoustic_room_profile/plain
	sound_environment = SOUND_ENVIRONMENT_PLAIN
	room_sound_tail = "open_space"
	is_open_space = TRUE
	low_band_transmission = 1
	mid_band_transmission = 0.999
	high_band_transmission = 0.997
	room_level_gain = 0.95
	reflection_gain = 1

/datum/acoustic_room_profile/space
	sound_environment = SOUND_ENVIRONMENT_GENERIC
	room_sound_tail = "open_space"
	is_open_space = TRUE
	low_band_transmission = 0.999
	mid_band_transmission = 0.997
	high_band_transmission = 0.99
	room_level_gain = 0.9
	reflection_gain = 0.96

/datum/acoustic_room_profile/parking_lot
	sound_environment = SOUND_ENVIRONMENT_PARKING_LOT
	is_open_space = TRUE
	low_band_transmission = 0.999
	mid_band_transmission = 0.996
	high_band_transmission = 0.99
	room_level_gain = 1.03
	reflection_gain = 1.1
	room_sound_tail = "reflective"

/datum/acoustic_room_profile/quarry
	sound_environment = SOUND_ENVIRONMENT_QUARRY
	low_band_transmission = 1
	mid_band_transmission = 0.996
	high_band_transmission = 0.984
	room_level_gain = 1.08
	reflection_gain = 1.24
	room_sound_tail = "large"

/datum/acoustic_room_profile/cave
	sound_environment = SOUND_ENVIRONMENT_CAVE
	low_band_transmission = 0.999
	mid_band_transmission = 0.995
	high_band_transmission = 0.985
	room_level_gain = 1.07
	reflection_gain = 1.2
	room_sound_tail = "large"

/datum/acoustic_room_profile/auditorium
	sound_environment = SOUND_ENVIRONMENT_AUDITORIUM
	room_sound_tail = "large"
	low_band_transmission = 0.999
	mid_band_transmission = 0.997
	high_band_transmission = 0.99
	room_level_gain = 1.09
	reflection_gain = 1.32

/datum/acoustic_room_profile/concert_hall
	sound_environment = SOUND_ENVIRONMENT_CONCERT_HALL
	room_sound_tail = "large"
	low_band_transmission = 1
	mid_band_transmission = 0.998
	high_band_transmission = 0.993
	room_level_gain = 1.12
	reflection_gain = 1.38

/datum/acoustic_room_profile/arena
	sound_environment = SOUND_ENVIRONMENT_ARENA
	room_sound_tail = "large"
	low_band_transmission = 1
	mid_band_transmission = 0.997
	high_band_transmission = 0.988
	room_level_gain = 1.1
	reflection_gain = 1.34

/datum/acoustic_room_profile/sewer
	sound_environment = SOUND_ENVIRONMENT_SEWER_PIPE
	room_sound_tail = "tunnel"
	low_band_transmission = 0.997
	mid_band_transmission = 0.985
	high_band_transmission = 0.95
	room_level_gain = 1.18
	reflection_gain = 1.4

/datum/acoustic_room_profile/underwater
	sound_environment = SOUND_ENVIRONMENT_UNDERWATER
	room_sound_tail = "dull"
	low_band_transmission = 0.96
	mid_band_transmission = 0.82
	high_band_transmission = 0.58
	room_level_gain = 0.8
	reflection_gain = 1.08

/datum/acoustic_room_profile/padded_cell
	sound_environment = SOUND_ENVIRONMENT_PADDED_CELL
	room_sound_tail = "dull"
	low_band_transmission = 0.985
	mid_band_transmission = 0.955
	high_band_transmission = 0.89
	room_level_gain = 0.88
	reflection_gain = 0.88

/datum/acoustic_room_profile/living_room
	sound_environment = SOUND_ENVIRONMENT_LIVINGROOM
	room_sound_tail = "middle"
	low_band_transmission = 0.996
	mid_band_transmission = 0.978
	high_band_transmission = 0.94
	room_level_gain = 0.96
	reflection_gain = 1.03

/datum/acoustic_room_profile/stone_room
	sound_environment = SOUND_ENVIRONMENT_STONEROOM
	room_sound_tail = "reflective"
	low_band_transmission = 0.999
	mid_band_transmission = 0.994
	high_band_transmission = 0.982
	room_level_gain = 1.13
	reflection_gain = 1.3

/datum/acoustic_room_profile/carpeted_hallway
	sound_environment = SOUND_ENVIRONMENT_CARPETED_HALLWAY
	room_sound_tail = "dull"
	low_band_transmission = 0.995
	mid_band_transmission = 0.965
	high_band_transmission = 0.915
	room_level_gain = 0.94
	reflection_gain = 0.96
	room_sound_tail = "reflective"

/datum/acoustic_room_profile/hallway
	sound_environment = SOUND_ENVIRONMENT_HALLWAY
	room_sound_tail = "reflective"
	low_band_transmission = 0.998
	mid_band_transmission = 0.99
	high_band_transmission = 0.975
	room_level_gain = 1.04
	reflection_gain = 1.16

/datum/acoustic_event_profile
	/// Frequent routine events use a direct ray; high-impact layers use the room graph.
	var/use_full_propagation = FALSE
	/// Relative energy represented by each frequency band, normalized when applied.
	var/low_band_weight = 0.30
	var/mid_band_weight = 0.45
	var/high_band_weight = 0.25
	/// Optional authored sample for each listener distance tier. Empty tiers use the main event sample.
	var/near_sound
	var/mid_sound
	var/far_sound
	/// Optional condition-specific samples. These replace the base sample when selected.
	var/occluded_sound
	var/indoor_sound
	var/outdoor_sound
	/// Weighted transmission below this value selects the occluded sample.
	var/occlusion_threshold = 0.5
	/// Minimum transmission gain for everyday effects, preserving their authored punch.
	/// Weapon reports and explosions keep the full frequency-dependent attenuation.
	var/transmission_gain_floor = 0
	var/near_distance = 5
	var/mid_distance = 12
	/// Multiplier on playsound's established maximum range.
	var/range_multiplier = 1
	/// Fine tuning for a tier, applied on top of ordinary distance attenuation.
	var/near_level_gain = 1
	var/mid_level_gain = 1
	var/far_level_gain = 1
	/// Optional event-size tails. Callers pass a size class after converting their own
	/// native scale (for example blast radius) to one of these shared categories.
	var/small_size_tail
	var/medium_size_tail
	var/large_size_tail
	var/small_size_tail_volume = 35
	var/medium_size_tail_volume = 35
	var/large_size_tail_volume = 35
	var/small_size_tail_range = 0
	var/medium_size_tail_range = 0
	var/large_size_tail_range = 0

/datum/acoustic_event_profile/world_sound
	/// Everyday effects keep some authored clarity through barriers, while still receiving
	/// room reverb/reflection. Loud transient events use their specialized profiles.
	low_band_weight = 0.30
	mid_band_weight = 0.45
	high_band_weight = 0.25
	transmission_gain_floor = 0.90

/datum/acoustic_event_profile/item_interaction
	/// Small handling sounds keep more of their authored attack and high-frequency detail.
	low_band_weight = 0.25
	mid_band_weight = 0.40
	high_band_weight = 0.35
	transmission_gain_floor = 0.98

/datum/acoustic_event_profile/weapon_report
	use_full_propagation = TRUE
	low_band_weight = 0.38
	mid_band_weight = 0.42
	high_band_weight = 0.20
	range_multiplier = 1.5

/datum/acoustic_event_profile/weapon_tail
	use_full_propagation = TRUE
	low_band_weight = 0.22
	mid_band_weight = 0.38
	high_band_weight = 0.40
	range_multiplier = 1.5

/datum/acoustic_event_profile/explosion
	use_full_propagation = TRUE
	/// Explosion callers classify their native blast radius into small/medium/large.
	low_band_weight = 0.45
	mid_band_weight = 0.40
	high_band_weight = 0.15
	range_multiplier = 1.5
	// Provisional layered endings until authored intensity recordings are added.
	small_size_tail = 'sound/effects/explosion/explosionfar.ogg'
	medium_size_tail = 'sound/effects/explosion/explosion_distant.ogg'
	large_size_tail = 'sound/effects/explosion/explosion_distant.ogg'
	small_size_tail_volume = 24
	medium_size_tail_volume = 32
	large_size_tail_volume = 40

/datum/acoustic_room_region
	/// All profiled floor turfs in this connected room. Shared by every turf cache entry.
	var/list/turfs = list()
	/// The acoustic treatment assigned to the room from its measured shape and exposure.
	var/datum/acoustic_room_profile/profile
	var/room_size = 0
	var/classification_reason = "not recorded"
	var/wall_ratio = 0
	var/open_ceiling_ratio = 0
	var/aspect_ratio = 1
	var/area_environment = SOUND_ENVIRONMENT_NONE
	/// Turf material counts collected during the same bounded room flood-fill.
	var/list/surface_counts = list()
	var/grass_coverage = 0
	var/carpet_coverage = 0
	var/wood_coverage = 0
	var/concrete_coverage = 0
	var/stone_coverage = 0
	var/tree_count = 0
	var/bush_count = 0
	var/vegetation_score = 0
	var/furniture_score = 0
	var/list/furniture_categories = list()
	var/furniture_category_count = 0
	var/furniture_turf_count = 0
	var/furniture_cluster_area_ratio = 0
	var/furniture_cluster_density = 0
	var/furniture_cluster_aspect_ratio = 1
	var/furniture_classification_accepted = FALSE
	var/furniture_classification_reason = "not evaluated"

/datum/acoustic_room_region/Destroy(force)
	profile = null
	turfs = null
	surface_counts = null
	furniture_categories = null
	return ..()

/datum/acoustic_system
	/// Cached boundary transmission for a turf; invalidated locally by construction and movement.
	var/list/boundary_cache = list()
	/// Cached room reflection estimates, shared by all listeners hearing the same event.
	var/list/reflection_gain_cache = list()
	/// Immutable profile datums cached by their type path.
	var/list/room_profiles = list()
	/// Instantiated ammunition-owned soundbanks, keyed by their datum type path.
	var/list/ammunition_soundbanks = list()
	/// Resolved profile per turf, including geometry-inferred profiles for SOUND_ENVIRONMENT_NONE.
	var/list/room_profile_by_turf = list()
	/// Room-wide automatic assignments; each member turf points to its shared region datum.
	var/list/room_region_by_turf = list()
	/// Short-lived propagation snapshots let stacked layers and rapid shots reuse stable
	/// source/range graph walks across ticks. Kept bounded and invalidated on geometry changes.
	var/list/transmission_cache_by_source = list()
	/// FIFO order for bounded snapshot eviction; avoids flushing every hot entry at once.
	var/list/transmission_cache_order = list()
	var/transmission_cache_tick = -1
	var/transmission_cache_entries = 0
	var/transmission_cache_hits = 0
	/// Same-tick reuse of frequent, direct-ray listener paths.
	var/list/direct_transmission_cache_by_source = list()
	var/direct_transmission_cache_tick = -1
	var/direct_transmission_cache_entries = 0
	var/direct_transmission_cache_hits = 0
	var/automatic_room_regions_assigned = 0
	var/automatic_room_turfs_assigned = 0
	/// Tunable evidence thresholds for automatic room designation.
	var/forest_min_grass_coverage = 0.25
	var/forest_min_vegetation_score_per_turf = 0.075
	var/tree_vegetation_score = 3
	var/bush_vegetation_score = 1
	var/plain_min_grass_coverage = 0.35
	var/mountain_min_stone_coverage = 0.4
	var/parking_lot_min_concrete_coverage = 0.55
	var/carpeted_hallway_min_carpet_coverage = 0.35
	var/living_room_min_furniture_score = 4
	var/living_room_furniture_score_per_turf = 0.08
	var/living_room_min_furniture_categories = 2
	/// Contents may refine a room only when its architecture is plausibly domestic.
	var/living_room_max_room_size = 96
	var/living_room_max_aspect_ratio = 2.2
	var/living_room_min_wall_ratio = 0.10
	var/living_room_min_cluster_area_ratio = 0.20
	var/living_room_min_furnished_turf_ratio = 0.04
	var/stone_room_min_stone_coverage = 0.5
	/// Per-object furnishing contributions; normalized against room turf count at resolution.
	var/sofa_furniture_score = 3
	var/bed_furniture_score = 3
	var/chair_furniture_score = 1
	var/table_furniture_score = 2
	var/storage_furniture_score = 2
	var/list/event_profiles = list()
	/// Lightweight counters for profiling graph cost before tuning search limits.
	var/transmission_searches = 0
	var/transmission_nodes_expanded = 0
	var/transmission_expansion_limit_hits = 0
	var/transmission_max_nodes_expanded = 0
	/// Searches restricted to explicit listener turf targets.
	var/transmission_targeted_searches = 0
	/// Total graph nodes expanded by listener-directed searches.
	var/transmission_targeted_nodes_expanded = 0
	/// Listener-directed searches that stopped after settling every target.
	var/transmission_targeted_early_terminations = 0
	/// Precomputed-listener events skipped because no listener turf was within acoustic range.
	var/transmission_targeted_empty_skips = 0
	var/direct_transmission_queries = 0

/// Returns cached propagation maps for a stable source/profile. Entries survive short firing
/// bursts across ticks, but are invalidated immediately when acoustic geometry changes.
/datum/acoustic_system/proc/get_transmission_snapshot(turf/source_turf, max_distance, profile)
	if(!source_turf)
		return

	// BYOND world.time is measured in deciseconds. Keep snapshots for at most one second:
	// enough to cover rapid fire from a stationary source without turning this into a
	// long-lived spatial cache. Geometry invalidation clears the cache immediately.
	var/cache_lifetime = 10
	while(length(transmission_cache_order))
		var/list/oldest_entry = transmission_cache_order[1]
		if(!oldest_entry || (world.time - oldest_entry[3]) <= cache_lifetime)
			break
		var/turf/expired_source = oldest_entry[1]
		var/list/expired_source_cache = transmission_cache_by_source[expired_source]
		if(expired_source_cache)
			expired_source_cache -= oldest_entry[2]
			if(!length(expired_source_cache))
				transmission_cache_by_source -= expired_source
		transmission_cache_order.Cut(1, 2)
		transmission_cache_entries = max(0, transmission_cache_entries - 1)

	transmission_cache_tick = world.time
	var/list/source_cache = transmission_cache_by_source[source_turf]
	if(!source_cache)
		source_cache = list()
		transmission_cache_by_source[source_turf] = source_cache
	var/datum/acoustic_event_profile/event_profile = get_event_profile(profile)
	var/low_weight = event_profile ? event_profile.low_band_weight : 1
	var/mid_weight = event_profile ? event_profile.mid_band_weight : 1
	var/high_weight = event_profile ? event_profile.high_band_weight : 1
	var/range_key = "[max_distance]|[low_weight]|[mid_weight]|[high_weight]"
	var/list/snapshot = source_cache[range_key]
	if(snapshot)
		transmission_cache_hits++
		return snapshot

	// Bound retained propagation maps. FIFO order is explicit and each insertion is
	// recorded below; this also repairs the missing queue insertion in the prior patch.
	if(transmission_cache_entries >= 8 && length(transmission_cache_order))
		var/list/oldest_entry = transmission_cache_order[1]
		var/turf/oldest_source = oldest_entry[1]
		var/list/oldest_source_cache = transmission_cache_by_source[oldest_source]
		if(oldest_source_cache)
			oldest_source_cache -= oldest_entry[2]
			if(!length(oldest_source_cache))
				transmission_cache_by_source -= oldest_source
		transmission_cache_order.Cut(1, 2)
		transmission_cache_entries = max(0, transmission_cache_entries - 1)
		source_cache = transmission_cache_by_source[source_turf]
		if(!source_cache)
			source_cache = list()
			transmission_cache_by_source[source_turf] = source_cache

	var/list/transmission_map = list()
	var/list/distance_map = list()
	get_transmission(source_turf, null, max_distance, null, transmission_map, distance_map, event_profile)
	snapshot = list()
	snapshot["transmission"] = transmission_map
	snapshot["distance"] = distance_map
	source_cache[range_key] = snapshot
	transmission_cache_order += list(list(source_turf, range_key, world.time))
	transmission_cache_entries++
	return snapshot

/// Returns TRUE only for structures that contribute to automatic room semantics.
/proc/is_acoustic_room_content_object(atom/thing)
	return istype(thing, /obj/structure/flora/tree) || istype(thing, /obj/structure/flora/bush) || istype(thing, /obj/structure/chair) || istype(thing, /obj/structure/bed) || istype(thing, /obj/structure/table) || istype(thing, /obj/structure/dresser)

/// Contents changes invalidate room designation, but do not flush propagation geometry caches.
/datum/acoustic_system/proc/invalidate_room_contents(turf/changed_turf)
	if(!changed_turf)
		return
	var/list/affected_turfs = list(changed_turf)
	for(var/direction in list(NORTH, EAST, SOUTH, WEST))
		var/turf/adjacent = get_step(changed_turf, direction)
		if(adjacent)
			affected_turfs += adjacent
	for(var/turf/affected_turf as anything in affected_turfs)
		var/datum/acoustic_room_region/affected_region = room_region_by_turf[affected_turf]
		if(affected_region)
			for(var/turf/region_turf as anything in affected_region.turfs)
				reflection_gain_cache -= region_turf
		else
			reflection_gain_cache -= affected_turf
		invalidate_room_profile(affected_turf)

/// Returns only the bank explicitly assigned by the fired casing. No caliber inference or fallback.
/datum/acoustic_system/proc/get_ammunition_soundbank(obj/item/ammo_casing/ammunition, was_suppressed = FALSE)
	if(!ammunition)
		return
	var/bank_path = was_suppressed ? ammunition.acoustic_soundbank_suppressed : ammunition.acoustic_soundbank
	if(!ispath(bank_path, /datum/acoustic_soundbank))
		return
	var/datum/acoustic_soundbank/bank = ammunition_soundbanks[bank_path]
	if(!bank)
		bank = new bank_path
		ammunition_soundbanks[bank_path] = bank
	return bank

/// Resolves only an exact room-tail class in the casing's bank. Missing entries intentionally produce no tail.
/datum/acoustic_system/proc/get_ammunition_room_tail(obj/item/ammo_casing/ammunition, datum/acoustic_room_profile/room_profile, was_suppressed = FALSE)
	if(!room_profile || !room_profile.room_sound_tail)
		return
	var/datum/acoustic_soundbank/bank = get_ammunition_soundbank(ammunition, was_suppressed)
	if(!bank)
		return
	return bank.room_tails[room_profile.room_sound_tail]

/// Doorway tiles are excluded from room flood-fill. Resolve them to an adjacent compartment
/// instead of inventing a third, geometry-fallback profile for the portal itself.
/datum/acoustic_system/proc/get_portal_room_profile(turf/portal_turf)
	if(!portal_turf)
		return
	var/list/candidate_profiles = list()
	var/list/candidate_counts = list()
	var/list/candidate_region_sizes = list()
	for(var/direction in list(NORTH, EAST, SOUTH, WEST))
		var/turf/neighbor = get_step(portal_turf, direction)
		if(!neighbor || neighbor.density || neighbor.opacity)
			continue
		var/contains_door = FALSE
		for(var/atom/movable/neighbor_object as anything in neighbor)
			if(istype(neighbor_object, /obj/machinery/door))
				contains_door = TRUE
				break
		if(contains_door)
			continue
		var/datum/acoustic_room_profile/neighbor_profile = get_room_profile(neighbor)
		if(!neighbor_profile)
			continue
		var/profile_index = candidate_profiles.Find(neighbor_profile)
		var/datum/acoustic_room_region/neighbor_region = room_region_by_turf[neighbor]
		if(!profile_index)
			candidate_profiles += neighbor_profile
			candidate_counts += 1
			candidate_region_sizes += neighbor_region ? neighbor_region.room_size : 1
		else
			candidate_counts[profile_index]++
			if(neighbor_region && neighbor_region.room_size > candidate_region_sizes[profile_index])
				candidate_region_sizes[profile_index] = neighbor_region.room_size
	var/best_index = 0
	if(length(candidate_profiles))
		for(var/index in 1 to length(candidate_profiles))
			if(!best_index || candidate_counts[index] > candidate_counts[best_index] || (candidate_counts[index] == candidate_counts[best_index] && candidate_region_sizes[index] > candidate_region_sizes[best_index]))
				best_index = index
	return best_index ? candidate_profiles[best_index] : null

/datum/acoustic_system/proc/get_room_profile(turf/room_turf)
	if(!room_turf)
		return
	var/datum/acoustic_room_profile/cached_turf_profile = room_profile_by_turf[room_turf]
	if(cached_turf_profile)
		return cached_turf_profile
	var/profile_path = room_turf.acoustic_room_profile
	var/area/room_area
	var/cache_key = profile_path
	if(!profile_path)
		room_area = get_area(room_turf)
		if(room_area)
			profile_path = room_area.acoustic_room_profile
		cache_key = profile_path
	if(!profile_path)
		var/has_door = FALSE
		for(var/atom/movable/portal_object as anything in room_turf)
			if(istype(portal_object, /obj/machinery/door))
				has_door = TRUE
				break
		if(has_door)
			var/datum/acoustic_room_profile/portal_profile = get_portal_room_profile(room_turf)
			if(portal_profile)
				return portal_profile
	if(!profile_path)
		room_area ||= get_area(room_turf)
	var/room_environment = room_area ? room_area.sound_environment : SOUND_ENVIRONMENT_NONE
	if(!profile_path)
		// Template-loaded and reservation turfs opt into automatic profiling even
		// when their area carries a broad legacy preset. Areas can contain many
		// physical rooms, so the generated result is assigned to turfs, not written
		// back to the shared /area.sound_environment variable.
		if(room_turf.acoustic_auto_profile || (room_area && room_area.acoustic_auto_profile) || (room_turf.turf_flags & RESERVATION_TURF) || room_environment == SOUND_ENVIRONMENT_NONE)
			return assign_automatic_room_profile(room_turf)
		cache_key = "environment_[room_environment]"
	var/datum/acoustic_room_profile/profile = room_profiles[cache_key]
	if(!profile)
		if(profile_path)
			if(!ispath(profile_path, /datum/acoustic_room_profile))
				profile_path = /datum/acoustic_room_profile/station
			profile = new profile_path
		else
			profile = new /datum/acoustic_room_profile
			profile.sound_environment = room_environment
			// Legacy area reverb presets give useful defaults without requiring map edits.
			// Keep per-tile transmission neutral; geometry supplies obstruction separately.
			profile.low_band_transmission = 1
			profile.mid_band_transmission = 1
			profile.high_band_transmission = 1
			profile.custom_sound_environment = get_custom_room_environment(room_environment)
			// Every native environment gets its own physical-room response. The
			// client's native BYOND preset remains authoritative for reverb unless
			// a deliberately authored custom array is supplied (currently bathroom).
			switch(room_environment)
				if(SOUND_ENVIRONMENT_NONE)
					profile.room_level_gain = 1
					profile.reflection_gain = 1
				if(SOUND_ENVIRONMENT_GENERIC)
					profile.room_sound_tail = "open_space"
					profile.low_band_transmission = 0.998
					profile.mid_band_transmission = 0.992
					profile.high_band_transmission = 0.985
					profile.room_level_gain = 1
					profile.reflection_gain = 1.02
				if(SOUND_ENVIRONMENT_PADDED_CELL)
					profile.room_sound_tail = "dull"
					profile.low_band_transmission = 0.985
					profile.mid_band_transmission = 0.955
					profile.high_band_transmission = 0.89
					profile.room_level_gain = 0.88
					profile.reflection_gain = 0.88
				if(SOUND_ENVIRONMENT_ROOM)
					profile.room_sound_tail = "middle"
					profile.low_band_transmission = 0.997
					profile.mid_band_transmission = 0.99
					profile.high_band_transmission = 0.975
					profile.room_level_gain = 1.02
					profile.reflection_gain = 1.08
				if(SOUND_ENVIRONMENT_BATHROOM)
					profile.low_band_transmission = 0.99
					profile.mid_band_transmission = 0.975
					profile.high_band_transmission = 0.93
					profile.room_level_gain = 1.15
					profile.reflection_gain = 1.35
					profile.room_sound_tail = "dull"
				if(SOUND_ENVIRONMENT_LIVINGROOM)
					profile.room_sound_tail = "middle"
					profile.low_band_transmission = 0.996
					profile.mid_band_transmission = 0.978
					profile.high_band_transmission = 0.94
					profile.room_level_gain = 0.96
					profile.reflection_gain = 1.03
				if(SOUND_ENVIRONMENT_STONEROOM)
					profile.room_sound_tail = "reflective"
					profile.low_band_transmission = 0.999
					profile.mid_band_transmission = 0.994
					profile.high_band_transmission = 0.982
					profile.room_level_gain = 1.13
					profile.reflection_gain = 1.3
				if(SOUND_ENVIRONMENT_AUDITORIUM)
					profile.room_sound_tail = "large"
					profile.low_band_transmission = 0.999
					profile.mid_band_transmission = 0.997
					profile.high_band_transmission = 0.99
					profile.room_level_gain = 1.09
					profile.reflection_gain = 1.32
				if(SOUND_ENVIRONMENT_CONCERT_HALL)
					profile.room_sound_tail = "large"
					profile.low_band_transmission = 1
					profile.mid_band_transmission = 0.998
					profile.high_band_transmission = 0.993
					profile.room_level_gain = 1.12
					profile.reflection_gain = 1.38
				if(SOUND_ENVIRONMENT_CAVE)
					profile.room_sound_tail = "large"
					profile.low_band_transmission = 0.999
					profile.mid_band_transmission = 0.995
					profile.high_band_transmission = 0.985
					profile.room_level_gain = 1.07
					profile.reflection_gain = 1.2
				if(SOUND_ENVIRONMENT_ARENA)
					profile.room_sound_tail = "large"
					profile.low_band_transmission = 1
					profile.mid_band_transmission = 0.997
					profile.high_band_transmission = 0.988
					profile.room_level_gain = 1.1
					profile.reflection_gain = 1.34
				if(SOUND_ENVIRONMENT_HANGAR)
					profile.room_sound_tail = "large"
					profile.low_band_transmission = 0.999
					profile.mid_band_transmission = 0.993
					profile.high_band_transmission = 0.978
					profile.room_level_gain = 1.06
					profile.reflection_gain = 1.18
				if(SOUND_ENVIRONMENT_CARPETED_HALLWAY)
					profile.room_sound_tail = "dull"
					profile.low_band_transmission = 0.995
					profile.mid_band_transmission = 0.965
					profile.high_band_transmission = 0.915
					profile.room_level_gain = 0.94
					profile.reflection_gain = 0.96
				if(SOUND_ENVIRONMENT_HALLWAY)
					profile.room_sound_tail = "reflective"
					profile.low_band_transmission = 0.998
					profile.mid_band_transmission = 0.99
					profile.high_band_transmission = 0.975
					profile.room_level_gain = 1.04
					profile.reflection_gain = 1.16
				if(SOUND_ENVIRONMENT_STONE_CORRIDOR)
					profile.room_sound_tail = "reflective"
					profile.low_band_transmission = 0.999
					profile.mid_band_transmission = 0.994
					profile.high_band_transmission = 0.98
					profile.room_level_gain = 1.1
					profile.reflection_gain = 1.28
				if(SOUND_ENVIRONMENT_ALLEY)
					profile.room_sound_tail = "reflective"
					profile.is_open_space = TRUE
					profile.low_band_transmission = 1
					profile.mid_band_transmission = 0.998
					profile.high_band_transmission = 0.992
					profile.room_level_gain = 0.97
					profile.reflection_gain = 1.04
				if(SOUND_ENVIRONMENT_FOREST)
					profile.room_sound_tail = "open_space"
					profile.is_open_space = TRUE
					profile.low_band_transmission = 0.998
					profile.mid_band_transmission = 0.985
					profile.high_band_transmission = 0.955
					profile.room_level_gain = 0.93
					profile.reflection_gain = 0.98
				if(SOUND_ENVIRONMENT_CITY)
					profile.room_sound_tail = "reflective"
					profile.is_open_space = TRUE
					profile.low_band_transmission = 0.999
					profile.mid_band_transmission = 0.994
					profile.high_band_transmission = 0.978
					profile.room_level_gain = 1
					profile.reflection_gain = 1.12
				if(SOUND_ENVIRONMENT_MOUNTAINS)
					profile.room_sound_tail = "open_space"
					profile.is_open_space = TRUE
					profile.low_band_transmission = 1
					profile.mid_band_transmission = 0.999
					profile.high_band_transmission = 0.994
					profile.room_level_gain = 0.96
					profile.reflection_gain = 1.08
				if(SOUND_ENVIRONMENT_QUARRY)
					profile.room_sound_tail = "large"
					profile.low_band_transmission = 1
					profile.mid_band_transmission = 0.996
					profile.high_band_transmission = 0.984
					profile.room_level_gain = 1.08
					profile.reflection_gain = 1.24
				if(SOUND_ENVIRONMENT_PLAIN)
					profile.room_sound_tail = "open_space"
					profile.is_open_space = TRUE
					profile.low_band_transmission = 1
					profile.mid_band_transmission = 0.999
					profile.high_band_transmission = 0.997
					profile.room_level_gain = 0.95
					profile.reflection_gain = 1
				if(SOUND_ENVIRONMENT_PARKING_LOT)
					profile.room_sound_tail = "reflective"
					profile.low_band_transmission = 0.999
					profile.mid_band_transmission = 0.996
					profile.high_band_transmission = 0.99
					profile.room_level_gain = 1.03
					profile.reflection_gain = 1.1
				if(SOUND_ENVIRONMENT_SEWER_PIPE)
					profile.room_sound_tail = "tunnel"
					profile.low_band_transmission = 0.997
					profile.mid_band_transmission = 0.985
					profile.high_band_transmission = 0.95
					profile.room_level_gain = 1.18
					profile.reflection_gain = 1.4
				if(SOUND_ENVIRONMENT_UNDERWATER)
					profile.room_sound_tail = "dull"
					profile.low_band_transmission = 0.96
					profile.mid_band_transmission = 0.82
					profile.high_band_transmission = 0.58
					profile.room_level_gain = 0.8
					profile.reflection_gain = 1.08
				if(SOUND_ENVIRONMENT_DRUGGED)
					profile.room_level_gain = 1
					profile.reflection_gain = 1.06
				if(SOUND_ENVIRONMENT_DIZZY)
					profile.room_level_gain = 0.98
					profile.reflection_gain = 1.08
				if(SOUND_ENVIRONMENT_PSYCHOTIC)
					profile.room_level_gain = 1.02
					profile.reflection_gain = 1.1
		room_profiles[cache_key] = profile
	room_profile_by_turf[room_turf] = profile
	return profile

/// Assign geometry-derived room environments to generated turfs after their map is built.
/// The room scan is constrained to the supplied footprint so adjacent live maps are not
/// accidentally absorbed into a generated room.
/datum/acoustic_system/proc/assign_room_profiles(list/room_turfs)
	if(!length(room_turfs))
		return
	transmission_cache_by_source.Cut()
	transmission_cache_order.Cut()
	transmission_cache_entries = 0
	var/list/footprint = list()
	for(var/turf/room_turf as anything in room_turfs)
		if(!room_turf)
			continue
		room_turf.acoustic_auto_profile = TRUE
		footprint[room_turf] = TRUE
		// A turf may have been queried for sound before a generated map finished
		// marking its footprint. Drop that legacy area-profile cache so the automatic
		// assignment below can replace it with a geometry-derived room region.
		if(!room_region_by_turf[room_turf])
			room_profile_by_turf -= room_turf
			reflection_gain_cache -= room_turf
	var/processed = 0
	for(var/turf/room_turf as anything in room_turfs)
		if(!room_turf || room_profile_by_turf[room_turf])
			continue
		var/area/room_area = get_area(room_turf)
		if(room_turf.acoustic_room_profile || (room_area && room_area.acoustic_room_profile))
			continue
		assign_automatic_room_profile(room_turf, footprint)
		processed++
		if(!(processed % 128))
			CHECK_TICK

/// Build one connected room region and assign its same acoustic treatment to every member turf.
/datum/acoustic_system/proc/assign_automatic_room_profile(turf/sample_turf, list/footprint)
	if(!sample_turf)
		return
	var/datum/acoustic_room_profile/cached_profile = room_profile_by_turf[sample_turf]
	if(cached_profile)
		return cached_profile
	var/list/region_turfs = list()
	var/list/area_environment_counts = list()
	var/list/surface_counts = list()
	var/tree_count = 0
	var/bush_count = 0
	var/vegetation_score = 0
	var/furniture_score = 0
	var/list/furniture_categories = list()
	var/furniture_turf_count = 0
	var/furniture_min_x = 0
	var/furniture_max_x = 0
	var/furniture_min_y = 0
	var/furniture_max_y = 0
	var/list/queue = list(sample_turf)
	var/list/visited = list()
	visited[sample_turf] = TRUE
	var/queue_index = 1
	var/wall_faces = 0
	var/open_faces = 0
	var/open_ceiling_tiles = 0
	var/min_x = sample_turf.x
	var/max_x = sample_turf.x
	var/min_y = sample_turf.y
	var/max_y = sample_turf.y
	var/static/list/cardinal_directions = list(NORTH, EAST, SOUTH, WEST)
	// Generated-map jobs receive their full turf footprint and must finish a whole
	// room. Ordinary lazy lookups stay bounded so an unpartitioned outdoor area
	// cannot trigger a world-sized flood on the first sound.
	var/room_scan_limit = footprint ? length(footprint) : 1024
	room_scan_limit = max(room_scan_limit, 1)

	while(queue_index <= length(queue) && length(region_turfs) < room_scan_limit)
		var/turf/current_turf = queue[queue_index++]
		if(!is_room_scan_turf(current_turf))
			continue
		region_turfs += current_turf
		var/area/current_area = get_area(current_turf)
		var/current_area_environment = current_area ? current_area.sound_environment : SOUND_ENVIRONMENT_NONE
		var/surface_key = "other"
		if(istype(current_turf, /turf/open/floor/grass))
			surface_key = "grass"
		else if(istype(current_turf, /turf/open/floor/carpet))
			surface_key = "carpet"
		else if(istype(current_turf, /turf/open/floor/wood))
			surface_key = "wood"
		else if(istype(current_turf, /turf/open/floor/concrete))
			surface_key = "concrete"
		else if(istype(current_turf, /turf/open/misc/asteroid))
			surface_key = "stone"
		else if(istype(current_turf, /turf/open/floor/plating))
			surface_key = "metal"
		var/previous_surface_count = surface_counts[surface_key]
		surface_counts[surface_key] = previous_surface_count ? previous_surface_count + 1 : 1
		var/has_furniture_on_turf = FALSE
		for(var/obj/structure/room_object in current_turf)
			if(istype(room_object, /obj/structure/flora/tree))
				tree_count++
				vegetation_score += tree_vegetation_score
			else if(istype(room_object, /obj/structure/flora/bush))
				bush_count++
				vegetation_score += bush_vegetation_score
			else if(istype(room_object, /obj/structure/chair/sofa))
				has_furniture_on_turf = TRUE
				furniture_score += sofa_furniture_score
				if(!("seating" in furniture_categories))
					furniture_categories += "seating"
			else if(istype(room_object, /obj/structure/bed))
				has_furniture_on_turf = TRUE
				furniture_score += bed_furniture_score
				if(!("sleeping" in furniture_categories))
					furniture_categories += "sleeping"
			else if(istype(room_object, /obj/structure/chair))
				has_furniture_on_turf = TRUE
				furniture_score += chair_furniture_score
				if(!("seating" in furniture_categories))
					furniture_categories += "seating"
			else if(istype(room_object, /obj/structure/table))
				has_furniture_on_turf = TRUE
				furniture_score += table_furniture_score
				if(!("table" in furniture_categories))
					furniture_categories += "table"
			else if(istype(room_object, /obj/structure/dresser))
				has_furniture_on_turf = TRUE
				furniture_score += storage_furniture_score
				if(!("storage" in furniture_categories))
					furniture_categories += "storage"
		if(has_furniture_on_turf)
			furniture_turf_count++
			if(!furniture_min_x)
				furniture_min_x = current_turf.x
				furniture_max_x = current_turf.x
				furniture_min_y = current_turf.y
				furniture_max_y = current_turf.y
			else
				furniture_min_x = min(furniture_min_x, current_turf.x)
				furniture_max_x = max(furniture_max_x, current_turf.x)
				furniture_min_y = min(furniture_min_y, current_turf.y)
				furniture_max_y = max(furniture_max_y, current_turf.y)
		var/environment_key = "[current_area_environment]"
		var/previous_environment_count = area_environment_counts[environment_key]
		area_environment_counts[environment_key] = previous_environment_count ? previous_environment_count + 1 : 1
		min_x = min(min_x, current_turf.x)
		max_x = max(max_x, current_turf.x)
		min_y = min(min_y, current_turf.y)
		max_y = max(max_y, current_turf.y)

		for(var/direction in cardinal_directions)
			var/turf/neighbor = get_step(current_turf, direction)
			if(!neighbor)
				wall_faces++
				continue
			if(!is_room_scan_turf(neighbor))
				wall_faces++
				continue
			if(footprint && !footprint[neighbor])
				open_faces++
				continue
			if(!visited[neighbor])
				visited[neighbor] = TRUE
				queue += neighbor

		var/turf/above_turf = GET_TURF_ABOVE(current_turf)
		if(istransparentturf(current_turf) || (above_turf && istype(above_turf, /turf/open/space)) || (!above_turf && (current_turf.turf_flags & RESERVATION_TURF || current_turf.acoustic_auto_profile)))
			open_ceiling_tiles++
		if(above_turf && (current_turf.acoustic_vertical_link || above_turf.acoustic_vertical_link || istransparentturf(current_turf) || istransparentturf(above_turf)))
			if((!footprint || footprint[above_turf]) && !visited[above_turf] && is_room_scan_turf(above_turf))
				visited[above_turf] = TRUE
				queue += above_turf
		var/turf/below_turf = GET_TURF_BELOW(current_turf)
		if(below_turf && (current_turf.acoustic_vertical_link || below_turf.acoustic_vertical_link || istransparentturf(current_turf) || istransparentturf(below_turf)))
			if((!footprint || footprint[below_turf]) && !visited[below_turf] && is_room_scan_turf(below_turf))
				visited[below_turf] = TRUE
				queue += below_turf

		if(!(length(region_turfs) % 128))
			CHECK_TICK

	if(!length(region_turfs))
		// Events can originate on walls, doors, or dense machinery. Keep those
		// source turfs usable while their surrounding geometry supplies the class.
		region_turfs += sample_turf
		var/auto_profile_path = infer_room_profile(sample_turf)
		return cache_automatic_room_region(region_turfs, auto_profile_path)

	var/room_size = length(region_turfs)
	var/room_area_tiles = max((max_x - min_x + 1) * (max_y - min_y + 1), 1)
	var/wall_ratio = wall_faces / max(room_size * 4, 1)
	var/open_ceiling_ratio = open_ceiling_tiles / room_size
	var/aspect_ratio = max((max_x - min_x + 1) / max(max_y - min_y + 1, 1), (max_y - min_y + 1) / max(max_x - min_x + 1, 1))
	var/grass_coverage = (surface_counts["grass"] ? surface_counts["grass"] : 0) / max(room_size, 1)
	var/carpet_coverage = (surface_counts["carpet"] ? surface_counts["carpet"] : 0) / max(room_size, 1)
	var/wood_coverage = (surface_counts["wood"] ? surface_counts["wood"] : 0) / max(room_size, 1)
	var/concrete_coverage = (surface_counts["concrete"] ? surface_counts["concrete"] : 0) / max(room_size, 1)
	var/stone_coverage = (surface_counts["stone"] ? surface_counts["stone"] : 0) / max(room_size, 1)
	var/vegetation_score_per_turf = vegetation_score / max(room_size, 1)
	var/furniture_category_count = length(furniture_categories)
	var/furniture_cluster_width = furniture_turf_count ? furniture_max_x - furniture_min_x + 1 : 0
	var/furniture_cluster_height = furniture_turf_count ? furniture_max_y - furniture_min_y + 1 : 0
	var/furniture_cluster_area = furniture_turf_count ? max(furniture_cluster_width * furniture_cluster_height, 1) : 0
	var/furniture_cluster_area_ratio = furniture_cluster_area / max(room_area_tiles, 1)
	var/furniture_cluster_density = furniture_turf_count / max(furniture_cluster_area, 1)
	var/furniture_cluster_aspect_ratio = furniture_turf_count ? max(furniture_cluster_width / max(furniture_cluster_height, 1), furniture_cluster_height / max(furniture_cluster_width, 1)) : 1
	var/furniture_turf_ratio = furniture_turf_count / max(room_size, 1)
	var/furniture_architecture_compatible = room_size <= living_room_max_room_size && aspect_ratio <= living_room_max_aspect_ratio && wall_ratio >= living_room_min_wall_ratio && open_ceiling_ratio < 0.45
	var/furniture_cluster_is_distributed = furniture_cluster_area_ratio >= living_room_min_cluster_area_ratio && furniture_turf_ratio >= living_room_min_furnished_turf_ratio && furniture_cluster_density >= 0.08 && furniture_cluster_aspect_ratio <= 2.5
	var/furniture_score_threshold = max(living_room_min_furniture_score, room_size * living_room_furniture_score_per_turf)
	var/furniture_classification_accepted = furniture_score >= furniture_score_threshold && furniture_category_count >= living_room_min_furniture_categories && furniture_architecture_compatible && furniture_cluster_is_distributed
	var/furniture_classification_reason = "rejected: furnishing score below threshold"
	if(furniture_score >= furniture_score_threshold)
		if(furniture_category_count < living_room_min_furniture_categories)
			furniture_classification_reason = "rejected: insufficient category diversity"
		else if(!furniture_architecture_compatible)
			furniture_classification_reason = "rejected: architecture is not a compact enclosed domestic space"
		else if(!furniture_cluster_is_distributed)
			furniture_classification_reason = "rejected: furniture is sparse or localized within the region"
		else
			furniture_classification_reason = "accepted: score, diversity, architecture, and distribution passed"
	var/profile_path = /datum/acoustic_room_profile/general_room
	var/classification_reason = "general enclosed geometry"
	// Prioritize compact geometry before missing-ceiling inference. Single-z
	// generated maps have no upper reservation turf even for small indoor rooms.
	if(room_size >= 12 && aspect_ratio >= 2.75)
		profile_path = /datum/acoustic_room_profile/corridor
		classification_reason = "elongated room geometry"
	else if(open_ceiling_ratio >= 0.45 && wall_ratio < 0.35)
		profile_path = /datum/acoustic_room_profile/open_space
		classification_reason = "open ceiling and low wall ratio"
	// The old 20-turf cutoff sent compact 24-29 tile rooms to the generic
	// profile, even when their perimeter clearly showed a tight enclosure.
	else if(room_size <= 48 && wall_ratio >= 0.12)
		profile_path = /datum/acoustic_room_profile/small_enclosed
		classification_reason = "compact perimeter enclosure"
	else if(room_size >= 64 && wall_ratio < 0.32)
		profile_path = /datum/acoustic_room_profile/general_room
		classification_reason = "large open interior geometry; semantic type unresolved"
	else if(open_faces && room_area_tiles <= room_size * 2 && wall_ratio < 0.25)
		profile_path = /datum/acoustic_room_profile/open_space
		classification_reason = "open footprint boundary and low wall ratio"

	// Surface and contents evidence refines geometry-derived candidates.
	// A forest requires grass coverage and a weighted vegetation score.
	if(profile_path == /datum/acoustic_room_profile/open_space)
		if(grass_coverage >= forest_min_grass_coverage && vegetation_score_per_turf >= forest_min_vegetation_score_per_turf)
			profile_path = /datum/acoustic_room_profile/forest
			classification_reason = "open geometry; grass coverage [round(grass_coverage * 100, 0.1)]%, vegetation score/turf [round(vegetation_score_per_turf, 0.01)]"
		else if(grass_coverage >= plain_min_grass_coverage)
			profile_path = /datum/acoustic_room_profile/plain
			classification_reason = "open geometry with grass-dominant surface and sparse vegetation"
		else if(stone_coverage >= mountain_min_stone_coverage)
			profile_path = /datum/acoustic_room_profile/mountains
			classification_reason = "open geometry with stone-dominant surface"
		else if(concrete_coverage >= parking_lot_min_concrete_coverage)
			profile_path = /datum/acoustic_room_profile/parking_lot
			classification_reason = "open geometry with concrete-dominant surface"
		else
			classification_reason = "open geometry with mixed or unclassified surface"
	else if(profile_path == /datum/acoustic_room_profile/corridor && carpet_coverage >= carpeted_hallway_min_carpet_coverage)
		profile_path = /datum/acoustic_room_profile/carpeted_hallway
		classification_reason = "corridor geometry with [round(carpet_coverage * 100, 0.1)]% carpet coverage"
	else if((profile_path == /datum/acoustic_room_profile/small_enclosed || profile_path == /datum/acoustic_room_profile/general_room) && furniture_classification_accepted)
		profile_path = /datum/acoustic_room_profile/living_room
		classification_reason = "domestic furnishing accepted; score [furniture_score], [furniture_category_count] categories, [round(furniture_cluster_area_ratio * 100, 0.1)]% spatial footprint"
	else if((profile_path == /datum/acoustic_room_profile/small_enclosed || profile_path == /datum/acoustic_room_profile/general_room) && stone_coverage >= stone_room_min_stone_coverage)
		profile_path = /datum/acoustic_room_profile/stone_room
		classification_reason = "enclosed room with stone-dominant surface"

	// Map-area presets provide semantic context; geometry still decides whether
	// that context is appropriate. This prevents a broad area preset from turning
	// every small room into an outdoor environment or every corridor into a hall.
	var/area_environment = SOUND_ENVIRONMENT_NONE
	var/most_common_environment_count = 0
	for(var/area_environment_key, environment_count in area_environment_counts)
		var/area_environment_value = text2num(area_environment_key)
		if(environment_count > most_common_environment_count || (environment_count == most_common_environment_count && area_environment == SOUND_ENVIRONMENT_NONE && area_environment_value != SOUND_ENVIRONMENT_NONE))
			most_common_environment_count = environment_count
			area_environment = area_environment_value
	// These are medium-specific rather than room-shape-specific and therefore
	// remain authoritative inside any automatically profiled room in their area.
	if(area_environment == SOUND_ENVIRONMENT_UNDERWATER)
		profile_path = /datum/acoustic_room_profile/underwater
		classification_reason = "underwater area context"
	else if(area_environment == SOUND_ENVIRONMENT_SEWER_PIPE)
		profile_path = /datum/acoustic_room_profile/sewer
		classification_reason = "sewer-pipe area context"
	else if(area_environment == SOUND_ENVIRONMENT_CAVE)
		profile_path = /datum/acoustic_room_profile/cave
		classification_reason = "cave/asteroid area context"
	else if(profile_path == /datum/acoustic_room_profile/corridor || profile_path == /datum/acoustic_room_profile/carpeted_hallway || profile_path == /datum/acoustic_room_profile/hallway)
		switch(area_environment)
			if(SOUND_ENVIRONMENT_CARPETED_HALLWAY)
				profile_path = /datum/acoustic_room_profile/carpeted_hallway
				classification_reason = "corridor geometry with carpeted-hallway area context"
			if(SOUND_ENVIRONMENT_HALLWAY)
				profile_path = /datum/acoustic_room_profile/hallway
				classification_reason = "corridor geometry with hallway area context"
	else if(profile_path == /datum/acoustic_room_profile/open_space || profile_path == /datum/acoustic_room_profile/forest || profile_path == /datum/acoustic_room_profile/plain || profile_path == /datum/acoustic_room_profile/mountains || profile_path == /datum/acoustic_room_profile/parking_lot || profile_path == /datum/acoustic_room_profile/alley || profile_path == /datum/acoustic_room_profile/space)
		switch(area_environment)
			if(SOUND_ENVIRONMENT_FOREST)
				profile_path = /datum/acoustic_room_profile/forest
				classification_reason = "open geometry with forest area context"
			if(SOUND_ENVIRONMENT_CITY)
				profile_path = /datum/acoustic_room_profile/city
				classification_reason = "open geometry with city area context"
			if(SOUND_ENVIRONMENT_MOUNTAINS)
				profile_path = /datum/acoustic_room_profile/mountains
				classification_reason = "open geometry with mountain area context"
			if(SOUND_ENVIRONMENT_ALLEY)
				profile_path = /datum/acoustic_room_profile/alley
				classification_reason = "open geometry with alley area context"
			if(SOUND_ENVIRONMENT_PLAIN)
				if(profile_path != /datum/acoustic_room_profile/forest)
					profile_path = /datum/acoustic_room_profile/plain
					classification_reason = "open geometry with plain area context"
			if(SOUND_ENVIRONMENT_GENERIC)
				profile_path = /datum/acoustic_room_profile/space
				classification_reason = "open geometry with generic/space area context"
			if(SOUND_ENVIRONMENT_PARKING_LOT)
				profile_path = /datum/acoustic_room_profile/parking_lot
				classification_reason = "open geometry with standard-station/parking-lot area context"
	else if((profile_path == /datum/acoustic_room_profile/large_hangar || profile_path == /datum/acoustic_room_profile/general_room || profile_path == /datum/acoustic_room_profile/auditorium || profile_path == /datum/acoustic_room_profile/concert_hall || profile_path == /datum/acoustic_room_profile/arena || profile_path == /datum/acoustic_room_profile/quarry) && room_size >= 48 && wall_ratio < 0.4)
		switch(area_environment)
			if(SOUND_ENVIRONMENT_AUDITORIUM)
				profile_path = /datum/acoustic_room_profile/auditorium
				classification_reason = "large-room geometry with auditorium area context"
			if(SOUND_ENVIRONMENT_CONCERT_HALL)
				profile_path = /datum/acoustic_room_profile/concert_hall
				classification_reason = "large-room geometry with concert-hall area context"
			if(SOUND_ENVIRONMENT_ARENA)
				profile_path = /datum/acoustic_room_profile/arena
				classification_reason = "large-room geometry with arena area context"
			if(SOUND_ENVIRONMENT_HANGAR)
				profile_path = /datum/acoustic_room_profile/large_hangar
				classification_reason = "large-room geometry with hangar area context"
			if(SOUND_ENVIRONMENT_CAVE)
				profile_path = /datum/acoustic_room_profile/cave
				classification_reason = "large-room geometry with cave/asteroid area context"
			if(SOUND_ENVIRONMENT_QUARRY)
				profile_path = /datum/acoustic_room_profile/quarry
				classification_reason = "large-room geometry with large-enclosed/quarry area context"
	else if((profile_path == /datum/acoustic_room_profile/small_enclosed || profile_path == /datum/acoustic_room_profile/general_room || profile_path == /datum/acoustic_room_profile/living_room || profile_path == /datum/acoustic_room_profile/stone_room) && room_size <= 48 && wall_ratio >= 0.12)
		switch(area_environment)
			if(SOUND_ENVIRONMENT_PADDED_CELL)
				profile_path = /datum/acoustic_room_profile/padded_cell
				classification_reason = "compact room with padded-cell area context"
			if(SOUND_ENVIRONMENT_LIVINGROOM)
				profile_path = /datum/acoustic_room_profile/living_room
				classification_reason = "compact room with living-room area context"
			if(SOUND_ENVIRONMENT_STONEROOM)
				profile_path = /datum/acoustic_room_profile/stone_room
				classification_reason = "compact room with stone-room area context"
			if(SOUND_ENVIRONMENT_CARPETED_HALLWAY)
				profile_path = /datum/acoustic_room_profile/carpeted_hallway
				classification_reason = "compact room with carpeted-hallway area context"
			if(SOUND_ENVIRONMENT_HALLWAY)
				profile_path = /datum/acoustic_room_profile/hallway
				classification_reason = "compact room with hallway area context"
	return cache_automatic_room_region(region_turfs, profile_path, classification_reason, wall_ratio, open_ceiling_ratio, aspect_ratio, area_environment, surface_counts, tree_count, bush_count, vegetation_score, furniture_score, furniture_categories, furniture_turf_count, furniture_cluster_area_ratio, furniture_cluster_density, furniture_cluster_aspect_ratio, furniture_classification_accepted, furniture_classification_reason)

/// Returns whether a turf can be part of an acoustically connected room.
/datum/acoustic_system/proc/is_room_scan_turf(turf/room_turf)
	if(!room_turf || room_turf.density || room_turf.opacity)
		return FALSE
	var/area/room_area = get_area(room_turf)
	if(room_turf.acoustic_room_profile || (room_area && room_area.acoustic_room_profile))
		return FALSE
	for(var/atom/movable/barrier as anything in room_turf)
		// A door is an acoustic portal, not part of either room's architectural
		// footprint. Exclude its turf from room designation even while the door is
		// open; otherwise flood-fill crosses the doorway and merges both rooms'
		// turf, furniture, and surface evidence into one shared profile. The sound
		// propagation graph still sees the door's actual density/transmission state,
		// so an open door remains acoustically connected without merging identities.
		if(istype(barrier, /obj/machinery/door))
			return FALSE
		if(barrier.density && barrier.anchored && istype(barrier, /obj/structure) && !is_acoustic_room_content_object(barrier))
			return FALSE
	return TRUE

/// Associates a shared profile datum and membership list with each discovered room tile.
/datum/acoustic_system/proc/cache_automatic_room_region(list/region_turfs, profile_path, classification_reason = "geometry fallback", wall_ratio = 0, open_ceiling_ratio = 0, aspect_ratio = 1, area_environment = SOUND_ENVIRONMENT_NONE, list/surface_counts = null, tree_count = 0, bush_count = 0, vegetation_score = 0, furniture_score = 0, list/furniture_categories = null, furniture_turf_count = 0, furniture_cluster_area_ratio = 0, furniture_cluster_density = 0, furniture_cluster_aspect_ratio = 1, furniture_classification_accepted = FALSE, furniture_classification_reason = "not evaluated")
	var/datum/acoustic_room_profile/profile = room_profiles[profile_path]
	if(!profile)
		profile = new profile_path
		room_profiles[profile_path] = profile
	var/datum/acoustic_room_region/room_region = new
	room_region.turfs = region_turfs
	room_region.profile = profile
	room_region.room_size = length(region_turfs)
	room_region.classification_reason = classification_reason
	room_region.wall_ratio = wall_ratio
	room_region.open_ceiling_ratio = open_ceiling_ratio
	room_region.aspect_ratio = aspect_ratio
	room_region.area_environment = area_environment
	room_region.surface_counts = surface_counts ? surface_counts.Copy() : list()
	room_region.grass_coverage = (room_region.surface_counts["grass"] ? room_region.surface_counts["grass"] : 0) / max(room_region.room_size, 1)
	room_region.carpet_coverage = (room_region.surface_counts["carpet"] ? room_region.surface_counts["carpet"] : 0) / max(room_region.room_size, 1)
	room_region.wood_coverage = (room_region.surface_counts["wood"] ? room_region.surface_counts["wood"] : 0) / max(room_region.room_size, 1)
	room_region.concrete_coverage = (room_region.surface_counts["concrete"] ? room_region.surface_counts["concrete"] : 0) / max(room_region.room_size, 1)
	room_region.stone_coverage = (room_region.surface_counts["stone"] ? room_region.surface_counts["stone"] : 0) / max(room_region.room_size, 1)
	room_region.tree_count = tree_count
	room_region.bush_count = bush_count
	room_region.vegetation_score = vegetation_score
	room_region.furniture_score = furniture_score
	room_region.furniture_categories = furniture_categories ? furniture_categories.Copy() : list()
	room_region.furniture_category_count = length(room_region.furniture_categories)
	room_region.furniture_turf_count = furniture_turf_count
	room_region.furniture_cluster_area_ratio = furniture_cluster_area_ratio
	room_region.furniture_cluster_density = furniture_cluster_density
	room_region.furniture_cluster_aspect_ratio = furniture_cluster_aspect_ratio
	room_region.furniture_classification_accepted = furniture_classification_accepted
	room_region.furniture_classification_reason = furniture_classification_reason
	for(var/turf/room_turf as anything in region_turfs)
		room_profile_by_turf[room_turf] = profile
		room_region_by_turf[room_turf] = room_region
		room_turf.auto_acoustic_sound_environment = profile.sound_environment
	automatic_room_regions_assigned++
	automatic_room_turfs_assigned += length(region_turfs)
	return profile

/// Infer a coarse acoustic room class from the four cardinal barriers and vertical exposure.
/datum/acoustic_system/proc/infer_room_profile(turf/sample_turf)
	var/cardinal_barriers = 0
	for(var/direction in list(NORTH, EAST, SOUTH, WEST))
		var/turf/neighbor = get_step(sample_turf, direction)
		if(!neighbor || neighbor.density || neighbor.opacity)
			cardinal_barriers++
			continue
		for(var/atom/movable/barrier as anything in neighbor)
			// Door leaves are excluded from room flood-fill in both states. Treat
			// their turf as a stable architectural boundary here as well; otherwise
			// an event originating on the doorway itself changes from enclosed to
			// open-room classification when the door toggles density.
			if(istype(barrier, /obj/machinery/door) || (barrier.density && barrier.anchored && istype(barrier, /obj/structure)))
				cardinal_barriers++
				break
	var/turf/above_turf = GET_TURF_ABOVE(sample_turf)
	// Single-z lazy templates have no reservation neighbor above them. In that
	// context, the top surface is exposed unless the surrounding walls enclose it.
	var/open_vertical = istransparentturf(sample_turf) || (above_turf && istype(above_turf, /turf/open/space)) || (!above_turf && (sample_turf.turf_flags & RESERVATION_TURF))
	if(open_vertical && cardinal_barriers <= 1)
		return /datum/acoustic_room_profile/open_space
	if(cardinal_barriers >= 3)
		return /datum/acoustic_room_profile/small_enclosed
	return /datum/acoustic_room_profile/general_room

/// Human-readable label for a native BYOND reverb environment ID.
/datum/acoustic_system/proc/get_sound_environment_label(sound_environment)
	switch(sound_environment)
		if(SOUND_ENVIRONMENT_NONE)
			return "None"
		if(SOUND_ENVIRONMENT_GENERIC)
			return "Generic"
		if(SOUND_ENVIRONMENT_PADDED_CELL)
			return "Padded Cell"
		if(SOUND_ENVIRONMENT_ROOM)
			return "Room"
		if(SOUND_ENVIRONMENT_BATHROOM)
			return "Bathroom"
		if(SOUND_ENVIRONMENT_LIVINGROOM)
			return "Living Room"
		if(SOUND_ENVIRONMENT_STONEROOM)
			return "Stone Room"
		if(SOUND_ENVIRONMENT_AUDITORIUM)
			return "Auditorium"
		if(SOUND_ENVIRONMENT_CONCERT_HALL)
			return "Concert Hall"
		if(SOUND_ENVIRONMENT_CAVE)
			return "Cave"
		if(SOUND_ENVIRONMENT_ARENA)
			return "Arena"
		if(SOUND_ENVIRONMENT_HANGAR)
			return "Hangar"
		if(SOUND_ENVIRONMENT_CARPETED_HALLWAY)
			return "Carpeted Hallway"
		if(SOUND_ENVIRONMENT_HALLWAY)
			return "Hallway"
		if(SOUND_ENVIRONMENT_STONE_CORRIDOR)
			return "Stone Corridor"
		if(SOUND_ENVIRONMENT_ALLEY)
			return "Alley"
		if(SOUND_ENVIRONMENT_FOREST)
			return "Forest"
		if(SOUND_ENVIRONMENT_CITY)
			return "City"
		if(SOUND_ENVIRONMENT_MOUNTAINS)
			return "Mountains"
		if(SOUND_ENVIRONMENT_QUARRY)
			return "Quarry"
		if(SOUND_ENVIRONMENT_PLAIN)
			return "Plain"
		if(SOUND_ENVIRONMENT_PARKING_LOT)
			return "Parking Lot"
		if(SOUND_ENVIRONMENT_SEWER_PIPE)
			return "Sewer Pipe"
		if(SOUND_ENVIRONMENT_UNDERWATER)
			return "Underwater"
		if(SOUND_ENVIRONMENT_DRUGGED)
			return "Drugged"
		if(SOUND_ENVIRONMENT_DIZZY)
			return "Dizzy"
		if(SOUND_ENVIRONMENT_PSYCHOTIC)
			return "Psychotic"
	return "Unknown ([sound_environment])"

/// Returns a provisional custom EAX-style reverb environment for existing area presets.
/datum/acoustic_system/proc/get_custom_room_environment(sound_environment)
	switch(sound_environment)
		if(SOUND_ENVIRONMENT_BATHROOM)
			return list(5, 0.9, -650, -450, -150, 0.7, 0.75, 1, -950, 0.004, -850, 0.008, 0.15, 0, 0.25, 0, -5, 5000, 250, 0, 90, 92, 63)
	return

/datum/acoustic_system/proc/get_event_profile(profile)
	if(istype(profile, /datum/acoustic_event_profile))
		return profile
	if(!ispath(profile, /datum/acoustic_event_profile))
		return
	var/datum/acoustic_event_profile/event_profile = event_profiles[profile]
	if(!event_profile)
		event_profile = new profile
		event_profiles[profile] = event_profile
	return event_profile

/datum/acoustic_system/proc/get_distance_sound(profile, distance)
	var/datum/acoustic_event_profile/event_profile = get_event_profile(profile)
	if(!event_profile)
		return
	if(distance <= event_profile.near_distance)
		return event_profile.near_sound
	if(distance <= event_profile.mid_distance)
		return event_profile.mid_sound
	return event_profile.far_sound

/// Selects one per-listener recording. Specific occlusion and room recordings take
/// precedence over range tiers; absent recordings fall through to the next condition.
/datum/acoustic_system/proc/get_event_sound(profile, distance, turf/listener_turf, list/transmission)
	var/datum/acoustic_event_profile/event_profile = get_event_profile(profile)
	if(!event_profile)
		return
	if(transmission && event_profile.occluded_sound)
		var/total_weight = event_profile.low_band_weight + event_profile.mid_band_weight + event_profile.high_band_weight
		if(total_weight > 0)
			var/received_gain = ((transmission[1] * event_profile.low_band_weight) + (transmission[2] * event_profile.mid_band_weight) + (transmission[3] * event_profile.high_band_weight)) / total_weight
			if(received_gain < event_profile.occlusion_threshold)
				return event_profile.occluded_sound
	if(listener_turf)
		var/datum/acoustic_room_profile/listener_room = get_room_profile(listener_turf)
		if(listener_room && listener_room.is_open_space && event_profile.outdoor_sound)
			return event_profile.outdoor_sound
		if((!listener_room || !listener_room.is_open_space) && event_profile.indoor_sound)
			return event_profile.indoor_sound
	return get_distance_sound(profile, distance)

/// Returns size-specific explosion/event tail settings. The caller retains control
/// over how its native magnitude maps to the shared size classes.
/datum/acoustic_system/proc/get_event_size_tail(profile, event_size_class)
	var/datum/acoustic_event_profile/event_profile = get_event_profile(profile)
	if(!event_profile)
		return
	var/tail_sound
	var/tail_volume
	var/tail_range
	switch(event_size_class)
		if(ACOUSTIC_EVENT_SIZE_SMALL)
			tail_sound = event_profile.small_size_tail
			tail_volume = event_profile.small_size_tail_volume
			tail_range = event_profile.small_size_tail_range
		if(ACOUSTIC_EVENT_SIZE_MEDIUM)
			tail_sound = event_profile.medium_size_tail
			tail_volume = event_profile.medium_size_tail_volume
			tail_range = event_profile.medium_size_tail_range
		if(ACOUSTIC_EVENT_SIZE_LARGE)
			tail_sound = event_profile.large_size_tail
			tail_volume = event_profile.large_size_tail_volume
			tail_range = event_profile.large_size_tail_range
	if(!tail_sound)
		return
	return list("sound" = tail_sound, "volume" = tail_volume, "range" = tail_range)

/datum/acoustic_system/proc/get_distance_level_gain(profile, distance)
	var/datum/acoustic_event_profile/event_profile = get_event_profile(profile)
	if(!event_profile)
		return 1
	if(distance <= event_profile.near_distance)
		return event_profile.near_level_gain
	if(distance <= event_profile.mid_distance)
		return event_profile.mid_level_gain
	return event_profile.far_level_gain

/datum/acoustic_system/proc/get_distance_tier(profile, distance)
	var/datum/acoustic_event_profile/event_profile = get_event_profile(profile)
	if(!event_profile || distance > event_profile.mid_distance)
		return "far"
	if(distance > event_profile.near_distance)
		return "mid"
	return "near"

/datum/acoustic_system/proc/get_reflection_gain(turf/room_turf)
	if(!room_turf)
		return 1
	var/cached_gain = reflection_gain_cache[room_turf]
	if(!isnull(cached_gain))
		return cached_gain
	var/datum/acoustic_room_profile/room_profile = get_room_profile(room_turf)
	if(room_profile)
		reflection_gain_cache[room_turf] = room_profile.reflection_gain
		return room_profile.reflection_gain

	// Unprofiled map rooms still get a modest acoustic response from nearby walls.
	// This estimates reflection from the four surrounding boundaries, not area type.
	var/high_band_leakage = 0
	var/boundary_count = 0
	for(var/direction in list(NORTH, EAST, SOUTH, WEST))
		var/turf/adjacent = get_step(room_turf, direction)
		if(!adjacent)
			continue
		var/list/boundary = get_boundary_transmission(adjacent)
		high_band_leakage += boundary[3]
		boundary_count++
	if(!boundary_count)
		reflection_gain_cache[room_turf] = 1
		return 1
	var/mean_leakage = high_band_leakage / boundary_count
	var/reflection_gain = clamp(1 + ((1 - mean_leakage) * 0.45), 1, 1.4)
	reflection_gain_cache[room_turf] = reflection_gain
	return reflection_gain

/datum/acoustic_system/proc/get_event_gain(profile, list/transmission, turf/source_turf, turf/listener_turf)
	var/datum/acoustic_event_profile/event_profile = get_event_profile(profile)
	if(!event_profile || !transmission)
		return 1
	var/total_weight = event_profile.low_band_weight + event_profile.mid_band_weight + event_profile.high_band_weight
	if(total_weight <= 0)
		return 1
	var/received_gain = ((transmission[1] * event_profile.low_band_weight) + (transmission[2] * event_profile.mid_band_weight) + (transmission[3] * event_profile.high_band_weight)) / total_weight
	var/source_reflection = get_reflection_gain(source_turf)
	var/listener_reflection = get_reflection_gain(listener_turf)
	var/mean_reflection = (source_reflection + listener_reflection) / 2
	var/datum/acoustic_room_profile/source_room = get_room_profile(source_turf)
	var/datum/acoustic_room_profile/listener_room = get_room_profile(listener_turf)
	var/source_room_gain = source_room ? source_room.room_level_gain : 1
	var/listener_room_gain = listener_room ? listener_room.room_level_gain : 1
	var/mean_room_gain = (source_room_gain + listener_room_gain) / 2
	received_gain = max(received_gain, event_profile.transmission_gain_floor)
	return clamp(received_gain * mean_reflection * mean_room_gain, 0, 1.8)

/datum/acoustic_system/proc/get_boundary_transmission(turf/boundary_turf)
	if(!boundary_turf)
		return list(1, 1, 1)
	var/list/cached = boundary_cache[boundary_turf]
	if(cached)
		return cached
	var/list/result = list(1, 1, 1)
	if(boundary_turf.acoustic_transmission)
		result = boundary_turf.acoustic_transmission.Copy()
	else if(boundary_turf.density || boundary_turf.opacity)
		result = list(0.58, 0.34, 0.14)
	var/datum/acoustic_room_profile/room_profile = get_room_profile(boundary_turf)
	if(room_profile)
		result[1] *= room_profile.low_band_transmission
		result[2] *= room_profile.mid_band_transmission
		result[3] *= room_profile.high_band_transmission

	for(var/atom/movable/blocker as anything in boundary_turf)
		var/list/blocker_transmission = blocker.acoustic_transmission
		if(!blocker_transmission && blocker.density && blocker.anchored && (istype(blocker, /obj/structure) || istype(blocker, /obj/machinery/door)))
			blocker_transmission = list(0.72, 0.46, 0.22)
		if(!blocker_transmission)
			continue
		for(var/band in 1 to 3)
			result[band] *= clamp(blocker_transmission[band] || 0, 0, 1)

	boundary_cache[boundary_turf] = result
	return result

/// Direct same-level ray used for routine sounds, reusing cached room and blocker data.
/datum/acoustic_system/proc/get_direct_transmission(turf/source_turf, turf/listener_turf, list/distance_out)
	if(!source_turf || !listener_turf || source_turf.z != listener_turf.z)
		return
	if(direct_transmission_cache_tick != world.time)
		direct_transmission_cache_by_source.Cut()
		direct_transmission_cache_entries = 0
		direct_transmission_cache_tick = world.time
	var/list/source_cache = direct_transmission_cache_by_source[source_turf]
	if(!source_cache)
		source_cache = list()
		direct_transmission_cache_by_source[source_turf] = source_cache
	var/list/cached_route = source_cache[listener_turf]
	if(cached_route)
		direct_transmission_cache_hits++
		if(distance_out)
			if(length(distance_out))
				distance_out[1] = cached_route["distance"]
			else
				distance_out += cached_route["distance"]
		return cached_route["transmission"]
	direct_transmission_queries++
	var/list/transmission = list(1, 1, 1)
	var/datum/acoustic_room_profile/source_profile = get_room_profile(source_turf)
	if(source_profile)
		transmission[1] *= source_profile.low_band_transmission
		transmission[2] *= source_profile.mid_band_transmission
		transmission[3] *= source_profile.high_band_transmission
	var/turf/current = source_turf
	var/step_limit = get_dist(source_turf, listener_turf) + 1
	var/step_count = 0
	while(current != listener_turf && step_count < step_limit)
		var/direction = get_dir(current, listener_turf)
		var/turf/next_turf = get_step(current, direction)
		if(!next_turf || next_turf == current)
			return
		var/list/edge = get_boundary_transmission(next_turf)
		for(var/band in 1 to 3)
			transmission[band] *= edge[band]
		if(direction == NORTHEAST || direction == SOUTHEAST || direction == SOUTHWEST || direction == NORTHWEST)
			var/cardinal_a = (direction == NORTHEAST || direction == NORTHWEST) ? NORTH : SOUTH
			var/cardinal_b = (direction == NORTHEAST || direction == SOUTHEAST) ? EAST : WEST
			var/list/corner_a = get_boundary_transmission(get_step(current, cardinal_a))
			var/list/corner_b = get_boundary_transmission(get_step(current, cardinal_b))
			for(var/band in 1 to 3)
				transmission[band] *= corner_a[band] * corner_b[band]
		current = next_turf
		step_count++
	if(current != listener_turf)
		return
	var/route_distance = get_dist_euclidean(source_turf, listener_turf)
	if(distance_out)
		if(length(distance_out))
			distance_out[1] = route_distance
		else
			distance_out += route_distance
	if(direct_transmission_cache_entries >= 256)
		direct_transmission_cache_by_source.Cut()
		direct_transmission_cache_entries = 0
		source_cache = list()
		direct_transmission_cache_by_source[source_turf] = source_cache
	source_cache[listener_turf] = list("transmission" = transmission, "distance" = route_distance)
	direct_transmission_cache_entries++
	return transmission

/// Compares frontier entries by route length, then weighted transmission quality.
/datum/acoustic_system/proc/frontier_entry_precedes(list/left_entry, list/right_entry)
	if(left_entry[1] < right_entry[1] - 0.001)
		return TRUE
	if(abs(left_entry[1] - right_entry[1]) < 0.001 && left_entry[3] > right_entry[3])
		return TRUE
	return FALSE

/// Binary min-heap insertion for bounded propagation.
/datum/acoustic_system/proc/push_transmission_frontier(list/frontier, list/entry)
	var/index = length(frontier) + 1
	// Assignment to frontier[index] does not extend an empty DM list. Append a
	// one-item wrapper so the route entry stays nested instead of flattening its fields.
	frontier += list(entry)
	while(index > 1)
		var/parent_index = (index - (index % 2)) / 2
		var/list/parent_entry = frontier[parent_index]
		if(!frontier_entry_precedes(entry, parent_entry))
			break
		frontier[index] = parent_entry
		index = parent_index
	frontier[index] = entry

/// Binary min-heap removal of the lowest-distance route.
/datum/acoustic_system/proc/pop_transmission_frontier(list/frontier)
	if(!length(frontier))
		return
	var/list/best_entry = frontier[1]
	var/last_index = length(frontier)
	var/list/last_entry = frontier[last_index]
	frontier.Cut(last_index, last_index + 1)
	if(length(frontier))
		var/index = 1
		var/heap_length = length(frontier)
		while(TRUE)
			var/left_index = index * 2
			if(left_index > heap_length)
				break
			var/better_child_index = left_index
			var/right_index = left_index + 1
			if(right_index <= heap_length && frontier_entry_precedes(frontier[right_index], frontier[left_index]))
				better_child_index = right_index
			var/list/child_entry = frontier[better_child_index]
			if(!frontier_entry_precedes(child_entry, last_entry))
				break
			frontier[index] = child_entry
			index = better_child_index
		frontier[index] = last_entry
	return best_entry

/// Relaxes one acoustic graph edge without allocating per-edge neighbor or candidate lists.
/datum/acoustic_system/proc/relax_transmission_edge(turf/current, turf/neighbor, step_cost, list/edge_a_transmission, list/edge_b_transmission, list/edge_c_transmission, max_distance, list/steps_by_turf, list/transmission_by_turf, list/previous_turf_by_turf, list/frontier, list/settled_turfs, low_weight, mid_weight, high_weight)
	if(settled_turfs[neighbor])
		return
	var/current_steps = steps_by_turf[current]
	var/next_steps = current_steps + step_cost
	if(next_steps > max_distance)
		return
	var/known_steps = steps_by_turf[neighbor]
	if(!isnull(known_steps) && known_steps < next_steps)
		return
	var/list/current_transmission = transmission_by_turf[current]
	var/new_low = current_transmission[1] * edge_a_transmission[1]
	var/new_mid = current_transmission[2] * edge_a_transmission[2]
	var/new_high = current_transmission[3] * edge_a_transmission[3]
	if(edge_b_transmission)
		new_low *= edge_b_transmission[1]
		new_mid *= edge_b_transmission[2]
		new_high *= edge_b_transmission[3]
	if(edge_c_transmission)
		new_low *= edge_c_transmission[1]
		new_mid *= edge_c_transmission[2]
		new_high *= edge_c_transmission[3]
	if(!isnull(known_steps) && abs(known_steps - next_steps) < 0.001)
		var/list/old_transmission = transmission_by_turf[neighbor]
		if(old_transmission && ((old_transmission[1] * low_weight) + (old_transmission[2] * mid_weight) + (old_transmission[3] * high_weight)) >= ((new_low * low_weight) + (new_mid * mid_weight) + (new_high * high_weight)))
			return
	steps_by_turf[neighbor] = next_steps
	transmission_by_turf[neighbor] = list(new_low, new_mid, new_high)
	if(previous_turf_by_turf)
		previous_turf_by_turf[neighbor] = current
	var/new_quality = (new_low * low_weight) + (new_mid * mid_weight) + (new_high * high_weight)
	var/list/frontier_entry = list(next_steps, neighbor, new_quality)
	push_transmission_frontier(frontier, frontier_entry)

/// Returns the best low/mid/high transmission along a bounded shortest path between two turfs.
/datum/acoustic_system/proc/get_transmission(turf/source_turf, turf/listener_turf, max_distance = SOUND_RANGE, list/path_out, list/transmission_map_out, list/distance_map_out, profile, list/target_turfs = null)
	if(!source_turf)
		return
	if(transmission_map_out)
		transmission_map_out.Cut()
	if(distance_map_out)
		distance_map_out.Cut()
	if(listener_turf && source_turf == listener_turf)
		if(path_out)
			path_out += source_turf
		var/list/direct_transmission = list(1, 1, 1)
		if(transmission_map_out)
			transmission_map_out[source_turf] = direct_transmission
		if(distance_map_out)
			distance_map_out[source_turf] = 0
		return direct_transmission
	if(listener_turf && source_turf.z != listener_turf.z && get_dist_euclidean(source_turf, listener_turf) > max_distance)
		return

	var/list/frontier = list()
	// Playback supplies output lists for every reachable turf. Reuse those as the
	// search maps instead of allocating two more large lists and copying them later.
	var/list/steps_by_turf = distance_map_out
	if(!steps_by_turf)
		steps_by_turf = list()
	steps_by_turf[source_turf] = 0
	var/list/transmission_by_turf = transmission_map_out
	if(!transmission_by_turf)
		transmission_by_turf = list()
	// Most sound playback requests only need per-turf transmission and distance.
	// Allocate predecessor links only for admin path traces that render a route.
	var/list/previous_turf_by_turf = path_out ? list() : null
	var/list/settled_turfs = list()
	var/datum/acoustic_event_profile/event_profile = get_event_profile(profile)
	var/low_weight = event_profile ? event_profile.low_band_weight : 1
	var/mid_weight = event_profile ? event_profile.mid_band_weight : 1
	var/high_weight = event_profile ? event_profile.high_band_weight : 1
	var/datum/acoustic_room_profile/source_profile = get_room_profile(source_turf)
	var/low_start_transmission = 1
	var/mid_start_transmission = 1
	var/high_start_transmission = 1
	if(source_profile)
		low_start_transmission = source_profile.low_band_transmission
		mid_start_transmission = source_profile.mid_band_transmission
		high_start_transmission = source_profile.high_band_transmission
	transmission_by_turf[source_turf] = list(low_start_transmission, mid_start_transmission, high_start_transmission)
	var/initial_quality = (low_start_transmission * low_weight) + (mid_start_transmission * mid_weight) + (high_start_transmission * high_weight)
	var/list/initial_entry = list(0, source_turf, initial_quality)
	push_transmission_frontier(frontier, initial_entry)
	var/expanded = 0
	var/pending_target_count = target_turfs ? length(target_turfs) : 0
	var/expansion_limit = clamp(round(max_distance * max_distance * 12), 512, 8192)
	var/static/list/acoustic_directions = list(NORTH, NORTHEAST, EAST, SOUTHEAST, SOUTH, SOUTHWEST, WEST, NORTHWEST)
	while(length(frontier) && expanded < expansion_limit && (!target_turfs || pending_target_count > 0))
		var/list/frontier_entry = pop_transmission_frontier(frontier)
		var/turf/current = frontier_entry[2]
		if(settled_turfs[current])
			continue
		// A stale heap entry is recognized from the authoritative search maps.
		// This avoids maintaining a second associative map of queued entries.
		var/current_best_steps = steps_by_turf[current]
		var/list/current_best_transmission = transmission_by_turf[current]
		if(isnull(current_best_steps) || !current_best_transmission)
			continue
		var/current_best_quality = (current_best_transmission[1] * low_weight) + (current_best_transmission[2] * mid_weight) + (current_best_transmission[3] * high_weight)
		if(abs(current_best_steps - frontier_entry[1]) >= 0.001 || abs(current_best_quality - frontier_entry[3]) >= 0.000001)
			continue
		settled_turfs[current] = TRUE
		if(target_turfs && target_turfs[current])
			pending_target_count--
			if(pending_target_count <= 0)
				expanded++
				break
		var/current_steps = steps_by_turf[current]
		var/list/current_transmission = transmission_by_turf[current]
		expanded++
		if(current_steps >= max_distance)
			continue
		// Resolve cardinal neighbors once. Diagonal corner checks below reuse these
		// turfs instead of issuing another four get_step() calls for every expansion.
		var/turf/north_turf = get_step(current, NORTH)
		var/turf/east_turf = get_step(current, EAST)
		var/turf/south_turf = get_step(current, SOUTH)
		var/turf/west_turf = get_step(current, WEST)
		// Resolve cardinal boundary transmission once per expanded node. Diagonal
		// edges reuse these same cardinal values for their corner-crossing checks.
		var/list/north_transmission = north_turf ? get_boundary_transmission(north_turf) : null
		var/list/east_transmission = east_turf ? get_boundary_transmission(east_turf) : null
		var/list/south_transmission = south_turf ? get_boundary_transmission(south_turf) : null
		var/list/west_transmission = west_turf ? get_boundary_transmission(west_turf) : null
		for(var/direction in acoustic_directions)
			var/turf/next_turf
			var/list/next_edge_transmission
			var/list/diagonal_crossed_a_transmission
			var/list/diagonal_crossed_b_transmission
			var/is_diagonal = FALSE
			switch(direction)
				if(NORTH)
					next_turf = north_turf
					next_edge_transmission = north_transmission
				if(EAST)
					next_turf = east_turf
					next_edge_transmission = east_transmission
				if(SOUTH)
					next_turf = south_turf
					next_edge_transmission = south_transmission
				if(WEST)
					next_turf = west_turf
					next_edge_transmission = west_transmission
				if(NORTHEAST)
					next_turf = get_step(current, NORTHEAST)
					next_edge_transmission = next_turf ? get_boundary_transmission(next_turf) : null
					diagonal_crossed_a_transmission = north_transmission
					diagonal_crossed_b_transmission = east_transmission
					is_diagonal = TRUE
				if(SOUTHEAST)
					next_turf = get_step(current, SOUTHEAST)
					next_edge_transmission = next_turf ? get_boundary_transmission(next_turf) : null
					diagonal_crossed_a_transmission = south_transmission
					diagonal_crossed_b_transmission = east_transmission
					is_diagonal = TRUE
				if(SOUTHWEST)
					next_turf = get_step(current, SOUTHWEST)
					next_edge_transmission = next_turf ? get_boundary_transmission(next_turf) : null
					diagonal_crossed_a_transmission = south_transmission
					diagonal_crossed_b_transmission = west_transmission
					is_diagonal = TRUE
				if(NORTHWEST)
					next_turf = get_step(current, NORTHWEST)
					next_edge_transmission = next_turf ? get_boundary_transmission(next_turf) : null
					diagonal_crossed_a_transmission = north_transmission
					diagonal_crossed_b_transmission = west_transmission
					is_diagonal = TRUE
			if(!next_turf)
				continue
			relax_transmission_edge(current, next_turf, is_diagonal ? 1.414 : 1, next_edge_transmission, diagonal_crossed_a_transmission, diagonal_crossed_b_transmission, max_distance, steps_by_turf, transmission_by_turf, previous_turf_by_turf, frontier, settled_turfs, low_weight, mid_weight, high_weight)
		var/turf/above_turf = GET_TURF_ABOVE(current)
		var/turf/below_turf = GET_TURF_BELOW(current)
		if(above_turf && (current.acoustic_vertical_link || above_turf.acoustic_vertical_link || istransparentturf(current) || istransparentturf(above_turf)))
			var/list/above_transmission = get_boundary_transmission(above_turf)
			relax_transmission_edge(current, above_turf, 5, above_transmission, null, null, max_distance, steps_by_turf, transmission_by_turf, previous_turf_by_turf, frontier, settled_turfs, low_weight, mid_weight, high_weight)
		if(below_turf && (current.acoustic_vertical_link || below_turf.acoustic_vertical_link || istransparentturf(current) || istransparentturf(below_turf)))
			var/list/below_transmission = get_boundary_transmission(below_turf)
			relax_transmission_edge(current, below_turf, 5, below_transmission, null, null, max_distance, steps_by_turf, transmission_by_turf, previous_turf_by_turf, frontier, settled_turfs, low_weight, mid_weight, high_weight)
	transmission_searches++
	transmission_nodes_expanded += expanded
	transmission_max_nodes_expanded = max(transmission_max_nodes_expanded, expanded)
	if(target_turfs)
		transmission_targeted_searches++
		transmission_targeted_nodes_expanded += expanded
		if(pending_target_count <= 0)
			transmission_targeted_early_terminations++
	if(length(frontier) && (!target_turfs || pending_target_count > 0))
		transmission_expansion_limit_hits++
	if(path_out && transmission_by_turf[listener_turf])
		var/turf/path_turf = listener_turf
		var/list/reversed_path = list(path_turf)
		while(path_turf != source_turf)
			path_turf = previous_turf_by_turf[path_turf]
			if(!path_turf)
				break
			reversed_path += path_turf
		for(var/path_index in length(reversed_path) to 1 step -1)
			path_out += reversed_path[path_index]
	if(!listener_turf)
		return transmission_map_out
	return transmission_by_turf[listener_turf]

/// Door state changes alter portal transmission, not the identity or contents of either room.
/// Keep room/profile/reflection caches intact and invalidate only route data that sampled the portal.
/datum/acoustic_system/proc/invalidate_portal_state(turf/portal_turf)
	if(!portal_turf)
		return
	transmission_cache_by_source.Cut()
	transmission_cache_order.Cut()
	direct_transmission_cache_by_source.Cut()
	direct_transmission_cache_entries = 0
	transmission_cache_entries = 0
	boundary_cache -= portal_turf

/// Drops cached boundary data around a changed tile so newly built/opened barriers take effect.
/datum/acoustic_system/proc/invalidate_turf(turf/changed_turf)
	if(!changed_turf)
		return
	// A door/wall change can alter every route captured in this tick's snapshots.
	transmission_cache_by_source.Cut()
	transmission_cache_order.Cut()
	direct_transmission_cache_by_source.Cut()
	direct_transmission_cache_entries = 0
	transmission_cache_entries = 0
	boundary_cache -= changed_turf
	reflection_gain_cache -= changed_turf
	invalidate_room_profile(changed_turf)
	for(var/direction in list(NORTH, EAST, SOUTH, WEST))
		var/turf/adjacent = get_step(changed_turf, direction)
		if(adjacent)
			boundary_cache -= adjacent
			reflection_gain_cache -= adjacent
			invalidate_room_profile(adjacent)
	var/turf/above_turf = GET_TURF_ABOVE(changed_turf)
	var/turf/below_turf = GET_TURF_BELOW(changed_turf)
	if(above_turf)
		boundary_cache -= above_turf
		reflection_gain_cache -= above_turf
		invalidate_room_profile(above_turf)
	if(below_turf)
		boundary_cache -= below_turf
		reflection_gain_cache -= below_turf
		invalidate_room_profile(below_turf)

/// Invalidates the complete cached room because a single wall change can split or join it.
/datum/acoustic_system/proc/invalidate_room_profile(turf/room_turf)
	if(!room_turf)
		return
	var/datum/acoustic_room_region/room_region = room_region_by_turf[room_turf]
	if(!room_region)
		room_profile_by_turf -= room_turf
		room_turf.auto_acoustic_sound_environment = SOUND_ENVIRONMENT_NONE
		return
	for(var/turf/assigned_turf as anything in room_region.turfs)
		room_profile_by_turf -= assigned_turf
		room_region_by_turf -= assigned_turf
		assigned_turf.auto_acoustic_sound_environment = SOUND_ENVIRONMENT_NONE
	qdel(room_region)

/datum/acoustic_system/proc/on_boundary_moved(atom/movable/source, atom/old_loc)
	SIGNAL_HANDLER
	GLOB.acoustic_system.invalidate_turf(get_turf(old_loc))
	GLOB.acoustic_system.invalidate_turf(get_turf(source))

/datum/acoustic_system/proc/on_boundary_opacity_changed(atom/source, new_opacity)
	SIGNAL_HANDLER
	var/turf/changed_turf = get_turf(source)
	if(istype(source, /obj/machinery/door))
		// Door opacity is a portal state, not a room-wall topology change. The
		// doorway turf is excluded from room designation whether open or closed.
		GLOB.acoustic_system.invalidate_portal_state(changed_turf)
		return
	GLOB.acoustic_system.invalidate_turf(changed_turf)

/datum/acoustic_system/proc/on_boundary_density_changed(atom/source)
	SIGNAL_HANDLER
	var/turf/changed_turf = get_turf(source)
	if(istype(source, /obj/machinery/door))
		// Opening/closing a door must not discard the adjacent room regions. Doing
		// so caused the same hallway to be reclassified against transient doorway
		// geometry and could replace its reverb preset. Only propagation caches
		// depend on the door's current passability.
		GLOB.acoustic_system.invalidate_portal_state(changed_turf)
		return
	GLOB.acoustic_system.invalidate_turf(changed_turf)

/// Makes a per-listener sound datum while preserving the original event's playback settings.
/proc/clone_sound_datum(sound/original)
	if(!original)
		return
	var/sound/clone = sound(original.file, repeat = original.repeat, wait = original.wait, channel = original.channel, volume = original.volume)
	clone.frequency = original.frequency
	clone.offset = original.offset
	clone.pan = original.pan
	var/list/original_params = original.params
	clone.params = original_params ? original_params.Copy() : original.params
	clone.pitch = original.pitch
	clone.priority = original.priority
	clone.status = original.status
	clone.x = original.x
	clone.y = original.y
	clone.z = original.z
	clone.falloff = original.falloff
	clone.environment = original.environment
	var/list/original_echo = original.echo
	clone.echo = original_echo ? original_echo.Copy() : original.echo
	clone.atom = original.atom
	clone.transform = original.transform
	return clone

GLOBAL_DATUM_INIT(acoustic_system, /datum/acoustic_system, new)

/turf/proc/set_acoustic_room_profile(profile_path)
	if(profile_path && !ispath(profile_path, /datum/acoustic_room_profile))
		CRASH("Invalid acoustic room profile [profile_path]")
	acoustic_room_profile = profile_path
	GLOB.acoustic_system.invalidate_turf(src)

/area/proc/set_acoustic_room_profile(profile_path)
	if(profile_path && !ispath(profile_path, /datum/acoustic_room_profile))
		CRASH("Invalid acoustic room profile [profile_path]")
	acoustic_room_profile = profile_path
	for(var/turf/room_turf as anything in src)
		GLOB.acoustic_system.invalidate_turf(room_turf)

/// Plays a weapon impact layer from its captured firing position.
/proc/play_weapon_sound_tail(origin_x, origin_y, origin_z, soundin, volume, vary, extrarange, acoustic_profile, list/precomputed_listeners = null)
	var/turf/origin = locate(origin_x, origin_y, origin_z)
	if(!origin || !soundin)
		return
	playsound(origin, soundin, volume, vary, extrarange, acoustic_profile = acoustic_profile, precomputed_listeners = precomputed_listeners, use_precomputed_listeners = !isnull(precomputed_listeners))
