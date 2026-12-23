/**
 * Acoustic topology, room character, and sound events are separate concerns.
 * Manual turf/area profiles override acoustic character; geometry and barriers own
 * physical compartments. Native area environments provide semantic context for
 * automatic classification. Events choose their own frequency-band mix.
 */

/atom
	/// Optional low, mid, and high frequency transmission multipliers (0 to 1).
	var/list/acoustic_transmission

/area
	/// Optional acoustic profile for every turf in this area. Individual turfs can override it.
	var/acoustic_room_profile
	/// Map-authored environment selection: AUTO, OVERRIDE, or HINT.
	/// AUTO is the compatibility default and retains legacy sound_environment hints.
	var/acoustic_mode = ACOUSTIC_MODE_AUTO
	/// Environment used by OVERRIDE or HINT. Must be SOUND_ENVIRONMENT_GENERIC..UNDERWATER.
	var/acoustic_environment = SOUND_ENVIRONMENT_NONE
	/// Optional authored surface class: grass, carpet, wood, concrete, stone, metal, or other.
	var/acoustic_material
	/// Optional absorption coefficient: scalar 0..1 or list(low, mid, high), each 0..1.
	var/acoustic_absorption
	/// Opts this area into geometry, surface, and contents-based room designation.
	var/acoustic_auto_profile = FALSE

/turf
	/// Preserves an acoustic room boundary after a door/portal is removed.
	/// This separates room classification without blocking sound propagation.
	var/acoustic_portal_boundary = FALSE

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
	/// Overall level adjustment contributed by this room for an event.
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
	sound_environment = SOUND_ENVIRONMENT_ROOM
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

/datum/acoustic_room_profile/forest_edge
	sound_environment = SOUND_ENVIRONMENT_FOREST
	room_sound_tail = "open_space"
	is_open_space = TRUE
	low_band_transmission = 0.997
	mid_band_transmission = 0.994
	high_band_transmission = 0.985
	room_level_gain = 0.98
	reflection_gain = 1.04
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
	// Space has no medium to carry an acoustic reflection tail.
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
	transmission_gain_floor = 0.10

/datum/acoustic_event_profile/item_interaction
	/// Small handling sounds keep more of their authored attack and high-frequency detail.
	low_band_weight = 0.25
	mid_band_weight = 0.40
	high_band_weight = 0.35
	transmission_gain_floor = 0.08

/datum/acoustic_event_profile/weapon_handling
	/// Mechanical weapon sounds use the same wall attenuation model as reports, but
	/// retain the inexpensive direct route used by routine sounds. These events are
	/// frequent enough that they should not launch a full propagation search each time.
	low_band_weight = 0.30
	mid_band_weight = 0.42
	high_band_weight = 0.28
	transmission_gain_floor = 0
	range_multiplier = 1

/datum/acoustic_event_profile/projectile_impact
	/// Projectile impacts are short transients; keep them subordinate to the report and let distance matter.
	low_band_weight = 0.30
	mid_band_weight = 0.45
	high_band_weight = 0.25
	transmission_gain_floor = 0.02
	near_distance = 5
	mid_distance = 12
	near_level_gain = 0.72
	mid_level_gain = 0.56
	far_level_gain = 0.40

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

/// Local acoustic subregion inside a physical compartment. Zones never create portals or block propagation.
/datum/acoustic_zone
	var/zone_id
	var/datum/acoustic_compartment/parent_compartment
	var/datum/acoustic_room_profile/profile
	var/list/turfs = list()
	var/tree_count = 0
	var/bush_count = 0
	var/vegetation_density = 0
	var/grass_coverage = 0
	var/classification_reason = "not classified"

/datum/acoustic_zone/Destroy(force)
	zone_id = null
	parent_compartment = null
	profile = null
	turfs = null
	return ..()

/datum/acoustic_compartment
	/// All profiled floor turfs in this acoustic compartment. Shared by every turf cache entry.
	var/list/turfs = list()
	/// Portals that currently reference this compartment; used for mutation-safe endpoint invalidation.
	var/list/portals = list()
	/// Listener-local blended reverb environments, keyed by the listener's resolved profile.
	/// Invalidated whenever a connected portal changes or the compartment is retired.
	var/list/listener_reverb_environment_cache = list()
	/// Doorway discovery is lazy and runs at most once per compartment between topology mutations.
	var/portals_discovered = FALSE
	/// Stable identity for this cached compartment instance. The datum itself is the identity.
	var/compartment_id
	/// Geometry-derived base profile from measured shape, exposure, surfaces, and contents.
	/// Per-turf manual
	/// acoustic overrides live in room_profile_by_turf and do not split topology.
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
	/// Forest refinement is queued separately from the movement/sound playback hot path.
	var/forest_zones_build_queued = FALSE
	var/forest_zones_built = FALSE

/datum/acoustic_compartment/Destroy(force)
	compartment_id = null
	profile = null
	turfs = null
	portals = null
	listener_reverb_environment_cache = null
	surface_counts = null
	furniture_categories = null
	return ..()

/// A doorway is a connection between acoustic compartments, never part of either compartment.
/// Its transmission is cached separately from the room profiles and is rebuilt on portal mutation.
/datum/acoustic_portal
	var/turf/portal_turf
	/// Every turf occupied by this physical opening. For multi-tile airlocks this is the leaf plus filler.
	var/list/portal_footprint = list()
	/// Host door object, kept opaque to the acoustic core.
	var/atom/movable/door
	/// Unique adjacent automatic or manual compartments. A portal may have more than two endpoints at junctions.
	var/list/connected_compartments = list()
	/// "closed", "open", or "destroyed_opening"; broken doors that remain passable are treated as open.
	var/state = "open"
	/// Normalized clear opening area. Doors are modeled as a tile-sized aperture.
	var/aperture_fraction = 1
	/// Estimated fraction of the portal tile obstructed by additional anchored blockers.
	var/obstruction_fraction = 0
	var/aperture_area = 1
	var/list/transmission = list(1, 1, 1)

/datum/acoustic_portal/Destroy(force)
	for(var/datum/acoustic_compartment/connected_compartment as anything in connected_compartments)
		if(connected_compartment && connected_compartment.portals)
			connected_compartment.portals -= src
	portal_turf = null
	portal_footprint = null
	door = null
	connected_compartments = null
	transmission = null
	return ..()

/// Host boundary for the portable acoustic core.
/// Implementations translate host-specific doors, windows, map materials, and contents into
/// normalized acoustic concepts. Core algorithms should depend on this contract, not game paths.
/datum/acoustic_host_adapter
/datum/acoustic_host_adapter/proc/is_door(atom/source)
	return FALSE

/// Lifecycle contract. The core owns invalidation policy; adapters own host signal wiring
/// and translate host lifecycle events into the core's normalized callbacks.
/datum/acoustic_host_adapter/proc/register_movable_boundary_signals(datum/acoustic_system/system, atom/movable/source)
	return FALSE

/datum/acoustic_host_adapter/proc/handle_movable_destroyed(datum/acoustic_system/system, atom/movable/source, turf/old_turf)
	return FALSE

/datum/acoustic_host_adapter/proc/handle_turf_replaced(datum/acoustic_system/system, turf/changed_turf)
	if(system && changed_turf)
		system.invalidate_turf(changed_turf, preserve_portal_boundary = FALSE)
	return TRUE

/datum/acoustic_host_adapter/proc/handle_room_content_lifecycle(datum/acoustic_system/system, atom/content, turf/old_turf, turf/new_turf)
	return FALSE

/datum/acoustic_host_adapter/proc/handle_listener_login(datum/acoustic_system/system, mob/listener)
	return system ? system.register_acoustic_listener(listener) : FALSE

/datum/acoustic_host_adapter/proc/handle_listener_logout(datum/acoustic_system/system, mob/listener)
	return system ? system.unregister_acoustic_listener(listener) : FALSE

/datum/acoustic_host_adapter/proc/resolve_door_component(atom/movable/door_component)
	return null

/// Optional closed-leaf transmission override for host-specific sealed doors.
/datum/acoustic_host_adapter/proc/get_closed_door_acoustic_transmission(atom/movable/door_component)
	return null

/// Some doors change room topology when opened instead of remaining portal boundaries.
/datum/acoustic_host_adapter/proc/door_state_changes_room_topology(atom/movable/door_component)
	return FALSE

/datum/acoustic_host_adapter/proc/resolve_door_on_turf(turf/door_turf)
	return null

/datum/acoustic_host_adapter/proc/resolve_portal_anchor_turf(turf/portal_tile)
	return portal_tile

/datum/acoustic_host_adapter/proc/resolve_portal_footprint(turf/portal_tile)
	return portal_tile ? list(portal_tile) : list()

/datum/acoustic_host_adapter/proc/is_window(atom/window_candidate)
	return FALSE

/datum/acoustic_host_adapter/proc/get_window_transmission(atom/window_candidate)
	return null

/datum/acoustic_host_adapter/proc/window_blocks_edge(atom/window_candidate, direction)
	return FALSE

/datum/acoustic_host_adapter/proc/is_structure(atom/candidate)
	return FALSE

/datum/acoustic_host_adapter/proc/is_structure_or_machinery(atom/candidate)
	return FALSE

/datum/acoustic_host_adapter/proc/is_room_content_object(atom/candidate)
	return FALSE

/// Vegetation-only classification is used for open/outdoor regions. It deliberately
/// avoids domestic-furniture subtype checks on every object in foliage-heavy turfs.
/datum/acoustic_host_adapter/proc/get_room_vegetation_class(atom/candidate)
	return null

/// Furniture-only classification is used after room geometry passes the domestic
/// architecture gate. It also upgrades a previously cached vegetation-only summary.
/datum/acoustic_host_adapter/proc/get_room_furniture_class(atom/candidate)
	return null

/// Returns one normalized category: tree, bush, sofa, bed, chair, table, dresser, or null.
/datum/acoustic_host_adapter/proc/get_room_content_class(atom/candidate)
	var/vegetation_class = get_room_vegetation_class(candidate)
	if(vegetation_class)
		return vegetation_class
	return get_room_furniture_class(candidate)

/// Returns one normalized surface category: grass, carpet, wood, concrete, stone, metal, or other.
/datum/acoustic_host_adapter/proc/get_surface_class(turf/surface_turf)
	return "other"

/datum/acoustic_host_adapter/proc/is_cave_terrain_turf(turf/candidate)
	return FALSE

/datum/acoustic_host_adapter/proc/is_space_turf(turf/candidate)
	return FALSE

/// Vertical-map geometry contract. The core must not depend on host-specific Z-level macros or turf flags.
/datum/acoustic_host_adapter/proc/get_turf_above(turf/sample_turf)
	return null

/datum/acoustic_host_adapter/proc/get_turf_below(turf/sample_turf)
	return null

/datum/acoustic_host_adapter/proc/is_transparent_turf(turf/sample_turf)
	return FALSE

/datum/acoustic_host_adapter/proc/is_reservation_turf(turf/sample_turf)
	return FALSE

/datum/acoustic_host_adapter/proc/has_vertical_acoustic_link(turf/sample_turf)
	return FALSE

/// Plays a listener-local sound through the host game's playback implementation.
/datum/acoustic_host_adapter/proc/play_local_sound(mob/listener, turf/turf_source, soundin, vol as num, vary, frequency, falloff_exponent, channel, pressure_affected, sound/sound_to_use, max_distance, falloff_distance, distance_multiplier, use_reverb, datum/preference/numeric/volume/volume_preference, min_volume, datum/acoustic_room_profile/acoustic_profile, list/acoustic_transmission, acoustic_distance, preserve_multitile_source = FALSE)
	return FALSE

/datum/acoustic_host_adapter/proc/get_area_acoustic_mode(area/area_source)
	return ACOUSTIC_MODE_AUTO

/datum/acoustic_host_adapter/proc/get_area_acoustic_environment(area/area_source)
	return area_source ? area_source.sound_environment : SOUND_ENVIRONMENT_NONE

/datum/acoustic_host_adapter/proc/is_area_environment_override(area/area_source)
	return FALSE

/// Returns a normalized 3-band absorption list, or null when no valid override is authored.
/datum/acoustic_host_adapter/proc/get_acoustic_absorption(turf/sample_turf)
	return null

/// Rimstation adapter: all concrete game paths are intentionally localized here.
/datum/acoustic_host_adapter/rimstation

/datum/acoustic_host_adapter/rimstation/is_door(atom/source)
	return istype(source, /obj/machinery/door)

/datum/acoustic_host_adapter/rimstation/register_movable_boundary_signals(datum/acoustic_system/system, atom/movable/source)
	if(!system || !source || !(source.density || source.opacity || source.acoustic_transmission || is_door(source)))
		return FALSE
	// Register exactly one owner for each signal. Listener movement generation is
	// updated by the existing on_boundary_moved handler; never install a second handler.
	system.RegisterSignal(source, COMSIG_MOVABLE_MOVED, TYPE_PROC_REF(/datum/acoustic_system, on_boundary_moved))
	system.RegisterSignal(source, COMSIG_ATOM_SET_OPACITY, TYPE_PROC_REF(/datum/acoustic_system, on_boundary_opacity_changed))
	system.RegisterSignal(source, COMSIG_ATOM_DENSITY_CHANGED, TYPE_PROC_REF(/datum/acoustic_system, on_boundary_density_changed))
	system.RegisterSignal(source, COMSIG_MOVABLE_SET_ANCHORED, TYPE_PROC_REF(/datum/acoustic_system, on_boundary_anchored_changed))
	system.RegisterSignal(source, COMSIG_ATOM_DIR_CHANGE, TYPE_PROC_REF(/datum/acoustic_system, on_boundary_dir_changed))
	return TRUE

/datum/acoustic_host_adapter/rimstation/handle_movable_destroyed(datum/acoustic_system/system, atom/movable/source, turf/old_turf)
	if(!system || !source || !old_turf || !(source.density || source.opacity || source.acoustic_transmission || is_door(source)))
		return FALSE
	if(is_door(source))
		// Preserve the boundary marker after a door is removed: adjacent compartments
		// were classified with the doorway excluded, and must not merge on destruction.
		old_turf.acoustic_portal_boundary = TRUE
		system.invalidate_portal_state(old_turf)
	else
		system.invalidate_turf(old_turf)
	return TRUE

/datum/acoustic_host_adapter/rimstation/handle_room_content_lifecycle(datum/acoustic_system/system, atom/content, turf/old_turf, turf/new_turf)
	if(!system || !content || !is_room_content_object(content))
		return FALSE
	if(old_turf)
		system.invalidate_room_contents(old_turf)
	if(new_turf && new_turf != old_turf)
		system.invalidate_room_contents(new_turf)
	return TRUE

/datum/acoustic_host_adapter/rimstation/get_turf_above(turf/sample_turf)
	return sample_turf ? GET_TURF_ABOVE(sample_turf) : null

/datum/acoustic_host_adapter/rimstation/get_turf_below(turf/sample_turf)
	return sample_turf ? GET_TURF_BELOW(sample_turf) : null

/datum/acoustic_host_adapter/rimstation/is_transparent_turf(turf/sample_turf)
	return sample_turf && istransparentturf(sample_turf)

/datum/acoustic_host_adapter/rimstation/is_reservation_turf(turf/sample_turf)
	return sample_turf && (sample_turf.turf_flags & RESERVATION_TURF)

/datum/acoustic_host_adapter/rimstation/has_vertical_acoustic_link(turf/sample_turf)
	return sample_turf && sample_turf.acoustic_vertical_link

/datum/acoustic_host_adapter/rimstation/play_local_sound(mob/listener, turf/turf_source, soundin, vol as num, vary, frequency, falloff_exponent, channel, pressure_affected, sound/sound_to_use, max_distance, falloff_distance, distance_multiplier, use_reverb, datum/preference/numeric/volume/volume_preference, min_volume, datum/acoustic_room_profile/acoustic_profile, list/acoustic_transmission, acoustic_distance, preserve_multitile_source = FALSE)
	if(!istype(listener) || QDELETED(listener))
		return FALSE
	return listener.playsound_local(turf_source, soundin, vol, vary, frequency, falloff_exponent, channel, pressure_affected, sound_to_use, max_distance, falloff_distance, distance_multiplier, use_reverb, volume_preference, min_volume, acoustic_profile, acoustic_transmission, acoustic_distance, preserve_multitile_source)

/datum/acoustic_host_adapter/rimstation/resolve_door_component(atom/movable/door_component)
	if(istype(door_component, /obj/machinery/door/firedoor))
		// An open emergency shutter is a clear opening, not an acoustic portal.
		// When closed, it is a sealed portal separating the adjoining compartments.
		var/obj/machinery/door/firedoor/firedoor = door_component
		return firedoor.density ? firedoor : null
	if(istype(door_component, /obj/machinery/door))
		return door_component
	if(istype(door_component, /obj/structure/fluff/airlock_filler))
		var/obj/structure/fluff/airlock_filler/airlock_filler = door_component
		if(airlock_filler.filled_airlock)
			return airlock_filler.filled_airlock
	return null

/datum/acoustic_host_adapter/rimstation/get_closed_door_acoustic_transmission(atom/movable/door_component)
	if(istype(door_component, /obj/machinery/door/firedoor))
		var/obj/machinery/door/firedoor/firedoor = door_component
		if(firedoor.density && firedoor.anchored)
			// Heavy emergency shutter with tight perimeter seals. The portal aperture
			// multiplier further reduces transmission while the leaf is closed.
			return list(0.25, 0.08, 0.015)
	return null

/datum/acoustic_host_adapter/rimstation/door_state_changes_room_topology(atom/movable/door_component)
	return istype(door_component, /obj/machinery/door/firedoor)

/datum/acoustic_host_adapter/rimstation/resolve_door_on_turf(turf/door_turf)
	if(!door_turf)
		return null
	for(var/atom/movable/door_component as anything in door_turf)
		var/atom/movable/owning_door = resolve_door_component(door_component)
		if(owning_door)
			return owning_door
	return null

/datum/acoustic_host_adapter/rimstation/resolve_portal_anchor_turf(turf/portal_tile)
	if(!portal_tile)
		return null
	var/atom/movable/owning_door = resolve_door_on_turf(portal_tile)
	if(owning_door)
		return get_turf(owning_door)
	return portal_tile

/datum/acoustic_host_adapter/rimstation/resolve_portal_footprint(turf/portal_tile)
	var/list/footprint = list()
	var/obj/machinery/door/owning_door = resolve_door_on_turf(portal_tile)
	if(!owning_door)
		if(portal_tile)
			footprint += portal_tile
		return footprint
	var/turf/anchor_turf = get_turf(owning_door)
	if(anchor_turf)
		footprint += anchor_turf
	if(owning_door.multi_tile && owning_door.filler)
		var/turf/filler_turf = get_turf(owning_door.filler)
		if(filler_turf && !(filler_turf in footprint))
			footprint += filler_turf
	return footprint

/datum/acoustic_host_adapter/rimstation/is_window(atom/window_candidate)
	return istype(window_candidate, /obj/structure/window)

/datum/acoustic_host_adapter/rimstation/get_window_transmission(atom/window_candidate)
	if(!is_window(window_candidate))
		return null
	var/obj/structure/window/window = window_candidate
	var/list/window_transmission = window.acoustic_transmission
	if(islist(window_transmission) && length(window_transmission) >= 3)
		return window_transmission
	if(istype(window, /obj/structure/window/reinforced))
		return list(0.66, 0.43, 0.24)
	return list(0.82, 0.64, 0.40)

/datum/acoustic_host_adapter/rimstation/window_blocks_edge(atom/window_candidate, direction)
	if(!is_window(window_candidate))
		return FALSE
	var/obj/structure/window/window = window_candidate
	return window.anchored && window.density && (window.fulltile || (window.dir & direction))

/datum/acoustic_host_adapter/rimstation/is_structure(atom/candidate)
	return istype(candidate, /obj/structure)

/datum/acoustic_host_adapter/rimstation/is_structure_or_machinery(atom/candidate)
	return istype(candidate, /obj/structure) || istype(candidate, /obj/machinery)

/datum/acoustic_host_adapter/rimstation/is_room_content_object(atom/candidate)
	return !!get_room_content_class(candidate)

/datum/acoustic_host_adapter/rimstation/get_room_vegetation_class(atom/candidate)
	// A stump is the remnant of a harvested tree, not standing vegetation.
	// Exclude it before the tree parent-type check so it contributes no foliage score.
	if(istype(candidate, /obj/structure/flora/tree/stump))
		return null
	if(istype(candidate, /obj/structure/flora/tree))
		return "tree"
	if(istype(candidate, /obj/structure/flora/bush))
		return "bush"
	return null

/datum/acoustic_host_adapter/rimstation/get_room_furniture_class(atom/candidate)
	// Order specific subtypes before their parents. These normalized classes feed
	// the existing score/category system; no acceptance threshold is changed.
	if(istype(candidate, /obj/structure/chair/sofa))
		return "sofa"
	if(istype(candidate, /obj/structure/bed))
		return "bed"
	if(istype(candidate, /obj/structure/chair))
		return "chair"
	if(istype(candidate, /obj/structure/table))
		return "table"
	if(istype(candidate, /obj/structure/dresser) || istype(candidate, /obj/structure/rack) || istype(candidate, /obj/structure/bookcase) || istype(candidate, /obj/structure/closet))
		return "dresser"
	return null

/datum/acoustic_host_adapter/rimstation/get_room_content_class(atom/candidate)
	var/vegetation_class = get_room_vegetation_class(candidate)
	if(vegetation_class)
		return vegetation_class
	return get_room_furniture_class(candidate)

/datum/acoustic_host_adapter/rimstation/get_surface_class(turf/surface_turf)
	if(!surface_turf)
		return "other"
	var/authored_material = surface_turf.acoustic_material
	if(!authored_material)
		var/area/surface_area = get_area(surface_turf)
		authored_material = surface_area ? surface_area.acoustic_material : null
	switch(authored_material)
		if("grass", "carpet", "wood", "concrete", "stone", "metal", "other")
			return authored_material
	if(istype(surface_turf, /turf/open/floor/grass))
		return "grass"
	if(istype(surface_turf, /turf/open/floor/carpet))
		return "carpet"
	if(istype(surface_turf, /turf/open/floor/wood))
		return "wood"
	if(istype(surface_turf, /turf/open/floor/concrete))
		return "concrete"
	if(istype(surface_turf, /turf/open/misc/asteroid))
		return "stone"
	if(istype(surface_turf, /turf/open/floor/plating))
		return "metal"	
	// Planetary and natural surfaces are acoustically distinct from station plating.
	if(istype(surface_turf, /turf/open/misc/grass))
		return "grass"
	if(istype(surface_turf, /turf/open/misc/snow))
		return "snow"
	if(istype(surface_turf, /turf/open/misc/beach) || istype(surface_turf, /turf/open/misc/sandy_dirt) || istype(surface_turf, /turf/open/misc/beach/sand))
		return "sand"
	if(istype(surface_turf, /turf/open/water) || istype(surface_turf, /turf/open/water))
		return "water"
	if(istype(surface_turf, /turf/open/misc/ice))
		return "ice"
	if(istype(surface_turf, /turf/open/misc/basalt) || istype(surface_turf, /turf/open/misc/asteroid))
		return "stone"
	if(istype(surface_turf, /turf/open/misc/ashplanet))
		return "ash"
	if(istype(surface_turf, /turf/open/misc/hay))
		return "grass"
	return "other"

/datum/acoustic_host_adapter/rimstation/is_cave_terrain_turf(turf/candidate)
	if(!candidate)
		return FALSE
	// Natural asteroid/basalt floors and explicitly named rock/cave/mineral
	// turfs are geological evidence. Do not infer caves from generic stone
	// construction materials such as indoor stone flooring.
	if(istype(candidate, /turf/open/misc/asteroid) || istype(candidate, /turf/open/misc/basalt))
		return TRUE
	var/turf_path_text = lowertext("[candidate.type]")
	return findtext(turf_path_text, "/rock") || findtext(turf_path_text, "/cave") || findtext(turf_path_text, "/asteroid") || findtext(turf_path_text, "/basalt") || findtext(turf_path_text, "/mineral") || findtext(turf_path_text, "/lavaland")

/datum/acoustic_host_adapter/rimstation/get_area_acoustic_mode(area/area_source)
	if(!area_source)
		return ACOUSTIC_MODE_AUTO
	switch(area_source.acoustic_mode)
		if(ACOUSTIC_MODE_OVERRIDE, ACOUSTIC_MODE_HINT)
			return area_source.acoustic_mode
	return ACOUSTIC_MODE_AUTO

/datum/acoustic_host_adapter/rimstation/get_area_acoustic_environment(area/area_source)
	if(!area_source)
		return SOUND_ENVIRONMENT_NONE
	var/mode = get_area_acoustic_mode(area_source)
	if(mode == ACOUSTIC_MODE_OVERRIDE)
		var/override_environment = area_source.acoustic_environment
		if(isnum(override_environment) && override_environment >= SOUND_ENVIRONMENT_GENERIC && override_environment <= SOUND_ENVIRONMENT_UNDERWATER)
			return override_environment
		// An incomplete OVERRIDE declaration must not silently turn the BYOND default
		// environment into an authored preset. Return NONE so room resolution falls back to AUTO.
		return SOUND_ENVIRONMENT_NONE
	if(mode == ACOUSTIC_MODE_HINT)
		var/hint_environment = area_source.acoustic_environment
		if(isnum(hint_environment) && hint_environment >= SOUND_ENVIRONMENT_GENERIC && hint_environment <= SOUND_ENVIRONMENT_UNDERWATER)
			return hint_environment
	// AUTO deliberately retains the legacy area.sound_environment behavior.
	return area_source.sound_environment

/datum/acoustic_host_adapter/rimstation/is_area_environment_override(area/area_source)
	if(get_area_acoustic_mode(area_source) != ACOUSTIC_MODE_OVERRIDE)
		return FALSE
	var/environment = get_area_acoustic_environment(area_source)
	return isnum(environment) && environment != SOUND_ENVIRONMENT_NONE

/datum/acoustic_host_adapter/rimstation/get_acoustic_absorption(turf/sample_turf)
	if(!sample_turf)
		return null
	var/authored_absorption = sample_turf.acoustic_absorption
	var/is_valid_absorption = isnum(authored_absorption) && authored_absorption >= 0 && authored_absorption <= 1
	if(islist(authored_absorption) && length(authored_absorption) == 3)
		is_valid_absorption = TRUE
		for(var/band in 1 to 3)
			if(!isnum(authored_absorption[band]) || authored_absorption[band] < 0 || authored_absorption[band] > 1)
				is_valid_absorption = FALSE
				break
	if(!is_valid_absorption)
		var/area/sample_area = get_area(sample_turf)
		authored_absorption = sample_area ? sample_area.acoustic_absorption : null
	if(isnum(authored_absorption))
		if(authored_absorption < 0 || authored_absorption > 1)
			return null
		return list(authored_absorption, authored_absorption, authored_absorption)
	if(!islist(authored_absorption) || length(authored_absorption) != 3)
		return null
	var/list/normalized_absorption = list()
	for(var/band in 1 to 3)
		if(!isnum(authored_absorption[band]) || authored_absorption[band] < 0 || authored_absorption[band] > 1)
			return null
		normalized_absorption += authored_absorption[band]
	return normalized_absorption

/datum/acoustic_host_adapter/rimstation/is_space_turf(turf/candidate)
	return istype(candidate, /turf/open/space)

/datum/acoustic_system
	/// Host integration boundary. Defaults to the Rimstation adapter; other builds may inject their own.
	var/datum/acoustic_host_adapter/host_adapter
	/// Modest listener-radius extension requested by acoustic playtesting. This changes the audible boundary, not authored event volume.
	var/hearing_range_multiplier = 1.25
	/// Cached boundary transmission for a turf; invalidated locally by construction and movement.
	var/list/boundary_cache = list()
	/// Normalized authored absorption per turf; false entries cache the absence of an override.
	var/list/acoustic_absorption_cache = list()
	/// Directional window transmission cached per source turf and route direction.
	var/list/window_edge_cache_by_turf = list()
	/// Cached room reflection estimates, shared by all listeners hearing the same event.
	var/list/reflection_gain_cache = list()
	/// Immutable profile datums cached by their type path.
	var/list/room_profiles = list()
	/// Instantiated ammunition-owned soundbanks, keyed by their datum type path.
	var/list/ammunition_soundbanks = list()
	/// Resolved profile per turf, including geometry-inferred profiles for SOUND_ENVIRONMENT_NONE.
	var/list/room_profile_by_turf = list()
	/// Cached semantic object counts per turf. Invalidated by room-content lifecycle hooks.
	var/list/room_content_summary_by_turf = list()
	var/room_content_summary_hits = 0
	var/room_content_summary_misses = 0
	var/room_content_objects_inspected = 0
	var/room_content_vegetation_only_builds = 0
	var/room_content_full_builds = 0
	var/room_content_furniture_cache_upgrades = 0
	var/room_content_furniture_objects_inspected = 0
	var/room_furniture_regions_skipped = 0
	var/room_furniture_regions_evaluated = 0
	/// Room-wide automatic assignments; each member turf points to its acoustic compartment datum.
	var/list/compartment_by_turf = list()
	/// Local acoustic zones are subordinate to physical compartments; they never alter portal topology.
	var/list/acoustic_zone_by_turf = list()
	var/list/acoustic_zones_by_compartment = list()
	var/acoustic_zones_built = 0
	var/acoustic_zone_turfs_assigned = 0
	var/acoustic_zone_cell_size = 8
	/// Explicit portal topology, keyed by doorway turf. Portals connect compartments without merging them.
	var/list/portal_by_turf = list()
	var/acoustic_portals_created = 0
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
	var/automatic_compartments_assigned = 0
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

	var/acoustic_stress_test_active = FALSE
	/// True only while a synthetic stress-test sound is inside playsound().
	var/acoustic_stress_test_injected_event = FALSE
	/// Cooperative stop flag checked between workload batches.
	var/acoustic_stress_test_stop_requested = FALSE

	/// Number of synthetic events injected by the active test.
	var/acoustic_stress_test_events = 0
	/// Total listener candidates processed for injected events.
	var/acoustic_stress_test_listener_candidates = 0
	/// Number of successful per-listener deliveries for injected events.
	var/acoustic_stress_test_successful_deliveries = 0

	/// Accumulated estimated CPU milliseconds spent inside injected playsound calls.
	var/acoustic_stress_test_event_cpu_ms_total = 0
	/// Peak estimated CPU milliseconds for one injected playsound call.
	var/acoustic_stress_test_event_cpu_ms_peak = 0
	/// Accumulated estimated CPU milliseconds spent discovering listeners.
	var/acoustic_stress_test_listener_discovery_cpu_ms_total = 0
	/// Peak estimated CPU milliseconds for one listener-discovery operation.
	var/acoustic_stress_test_listener_discovery_cpu_ms_peak = 0
	/// Negative listener-discovery cache. Entries are valid only while no client mob has moved/logged in/out
	/// and no acoustic geometry mutation has occurred. FIFO-bounded to prevent source-turf churn.
	var/list/empty_listener_query_cache = list()
	var/list/empty_listener_query_cache_order = list()
	var/listener_discovery_generation = 0
	var/listener_topology_generation = 0
	var/empty_listener_query_cache_limit = 512

/// Builds a cache key for a confirmed empty listener query. Exact source turf and range are
/// required; listener movement/login and geometry mutation advance the generations.
/datum/acoustic_system/proc/get_empty_listener_query_cache_key(turf/source_turf, listener_range)
	if(!source_turf)
		return null
	return "[REF(source_turf)]|[listener_range]|[listener_discovery_generation]|[listener_topology_generation]"

/datum/acoustic_system/proc/has_cached_empty_listener_query(turf/source_turf, listener_range)
	var/cache_key = get_empty_listener_query_cache_key(source_turf, listener_range)
	return cache_key && !!empty_listener_query_cache[cache_key]

/datum/acoustic_system/proc/cache_empty_listener_query(turf/source_turf, listener_range)
	var/cache_key = get_empty_listener_query_cache_key(source_turf, listener_range)
	if(!cache_key || empty_listener_query_cache[cache_key])
		return
	while(length(empty_listener_query_cache_order) >= empty_listener_query_cache_limit)
		var/oldest_key = empty_listener_query_cache_order[1]
		empty_listener_query_cache_order.Cut(1, 2)
		empty_listener_query_cache -= oldest_key
	empty_listener_query_cache[cache_key] = TRUE
	empty_listener_query_cache_order += cache_key

/datum/acoustic_system/proc/register_acoustic_listener(mob/listener)
	if(!listener || !listener.client)
		return FALSE
	listener_discovery_generation++
	return TRUE

/datum/acoustic_system/proc/unregister_acoustic_listener(mob/listener)
	if(!listener)
		return FALSE
	listener_discovery_generation++
	return TRUE

/// Returns the configured host adapter, lazily defaulting to the Rimstation integration.
/datum/acoustic_system/proc/get_host_adapter() as /datum/acoustic_host_adapter
	if(!host_adapter)
		host_adapter = new /datum/acoustic_host_adapter/rimstation
	return host_adapter

/// Replace the default integration adapter before acoustic map discovery starts.
/// Ownership transfers to the acoustic system; the previous adapter is deleted.
/datum/acoustic_system/proc/get_turf_acoustic_absorption(turf/sample_turf)
	if(!sample_turf)
		return null
	var/cached_absorption = acoustic_absorption_cache[sample_turf]
	if(!isnull(cached_absorption))
		return islist(cached_absorption) ? cached_absorption : null
	// Door/portal footprints are governed by portal transmission, not surface absorption.
	if(sample_turf.acoustic_portal_boundary || get_acoustic_door_on_turf(sample_turf))
		acoustic_absorption_cache[sample_turf] = FALSE
		return null
	var/list/resolved_absorption = get_host_adapter().get_acoustic_absorption(sample_turf)
	if(islist(resolved_absorption) && length(resolved_absorption) == 3)
		acoustic_absorption_cache[sample_turf] = resolved_absorption
		return resolved_absorption
	acoustic_absorption_cache[sample_turf] = FALSE
	return null

/datum/acoustic_system/proc/set_host_adapter(datum/acoustic_host_adapter/new_adapter)
	if(!new_adapter || new_adapter == host_adapter)
		return FALSE
	// Cached compartments and portals embed host-derived geometry decisions. Do not
	// permit adapter replacement after discovery has started unless caches are rebuilt.
	if(length(room_profile_by_turf) || length(compartment_by_turf) || length(portal_by_turf))
		stack_trace("Cannot replace acoustic host adapter after room/portal discovery has started.")
		return FALSE
	if(host_adapter)
		qdel(host_adapter)
	host_adapter = new_adapter
	return TRUE

/// Returns cached propagation maps for a stable source/profile. Entries survive short firing
/// bursts across ticks, but are invalidated immediately when acoustic geometry changes.
/datum/acoustic_system/proc/get_transmission_snapshot(turf/source_turf, max_distance, profile, list/target_turfs = null)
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
	var/target_key = "full"
	if(target_turfs)
		// Targeted searches stop as soon as every requested turf is settled. Cache them
		// only under the exact destination set; a different listener layout must not
		// accidentally reuse an incomplete map.
		var/list/target_refs = list()
		for(var/turf/target_turf as anything in target_turfs)
			target_refs += REF(target_turf)
		target_refs = sort_list(target_refs, GLOBAL_PROC_REF(cmp_text_asc))
		target_key = jointext(target_refs, ";")
	var/range_key = "[max_distance]|[low_weight]|[mid_weight]|[high_weight]|[target_key]"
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
	get_transmission(source_turf, null, max_distance, null, transmission_map, distance_map, event_profile, target_turfs)
	snapshot = list()
	snapshot["transmission"] = transmission_map
	snapshot["distance"] = distance_map
	source_cache[range_key] = snapshot
	transmission_cache_order += list(list(source_turf, range_key, world.time))
	transmission_cache_entries++
	return snapshot

/// Returns TRUE only for structures that contribute to automatic room semantics.
/proc/is_acoustic_room_content_object(atom/thing)
	return GLOB.acoustic_system.get_host_adapter().is_room_content_object(thing)

/// Build a compact semantic summary once per turf. Outdoor regions initially cache
/// vegetation only; furniture is scanned only after the completed geometry passes the
/// domestic-architecture gate. A later domestic query upgrades the same cache entry.
/datum/acoustic_system/proc/get_room_content_summary(turf/sample_turf, include_furniture = FALSE)
	if(!sample_turf)
		return null
	var/list/cached_summary = room_content_summary_by_turf[sample_turf]
	if(cached_summary)
		if(!include_furniture || cached_summary["furniture_scanned"])
			room_content_summary_hits++
			return cached_summary
		// This turf was previously visited as part of a non-domestic region. Add only
		// furniture classes; preserve the cached vegetation counts without rescanning them.
		room_content_furniture_cache_upgrades++
		var/datum/acoustic_host_adapter/upgrade_adapter = get_host_adapter()
		for(var/atom/room_object as anything in sample_turf)
			room_content_objects_inspected++
			room_content_furniture_objects_inspected++
			var/furniture_class = upgrade_adapter.get_room_furniture_class(room_object)
			if(furniture_class && cached_summary[furniture_class] != null)
				cached_summary[furniture_class]++
		cached_summary["furniture_scanned"] = TRUE
		return cached_summary
	room_content_summary_misses++
	var/list/summary = list("tree" = 0, "bush" = 0, "sofa" = 0, "bed" = 0, "chair" = 0, "table" = 0, "dresser" = 0, "furniture_scanned" = include_furniture)
	var/datum/acoustic_host_adapter/adapter = get_host_adapter()
	if(include_furniture)
		room_content_full_builds++
	else
		room_content_vegetation_only_builds++
	for(var/atom/room_object as anything in sample_turf)
		room_content_objects_inspected++
		var/content_class
		if(include_furniture)
			room_content_furniture_objects_inspected++
			content_class = adapter.get_room_content_class(room_object)
		else
			content_class = adapter.get_room_vegetation_class(room_object)
		if(content_class && summary[content_class] != null)
			summary[content_class]++
	room_content_summary_by_turf[sample_turf] = summary
	return summary

/// Contents changes invalidate room designation, but do not flush propagation geometry caches.
/datum/acoustic_system/proc/invalidate_room_contents(turf/changed_turf)
	if(!changed_turf)
		return
	room_content_summary_by_turf -= changed_turf
	invalidate_acoustic_portals_near(changed_turf)
	var/list/affected_turfs = list(changed_turf)
	for(var/direction in list(NORTH, EAST, SOUTH, WEST))
		var/turf/adjacent = get_step(changed_turf, direction)
		if(adjacent)
			affected_turfs += adjacent
	for(var/turf/affected_turf as anything in affected_turfs)
		var/datum/acoustic_compartment/affected_region = compartment_by_turf[affected_turf]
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


/// Compatibility facade retained for existing integration callsites.
/// Concrete door/filler paths live in the selected host adapter.
/proc/get_acoustic_door_component(atom/movable/door_component)
	return GLOB.acoustic_system.get_host_adapter().resolve_door_component(door_component)

/proc/get_acoustic_door_on_turf(turf/door_turf)
	return GLOB.acoustic_system.get_host_adapter().resolve_door_on_turf(door_turf)

/proc/get_acoustic_portal_anchor_turf(turf/portal_tile)
	return GLOB.acoustic_system.get_host_adapter().resolve_portal_anchor_turf(portal_tile)

/proc/get_acoustic_portal_footprint(turf/portal_tile)
	return GLOB.acoustic_system.get_host_adapter().resolve_portal_footprint(portal_tile)

/// Doorway tiles are excluded from room flood-fill. Resolve them to an adjacent compartment
/// instead of inventing a third, geometry-fallback profile for the portal itself.
/datum/acoustic_system/proc/get_portal_room_profile(turf/portal_turf)
	if(!portal_turf)
		return
	var/list/footprint = get_acoustic_portal_footprint(portal_turf)
	var/list/candidate_profiles = list()
	var/list/candidate_counts = list()
	var/list/candidate_compartment_sizes = list()
	for(var/turf/footprint_turf as anything in footprint)
		for(var/direction in list(NORTH, EAST, SOUTH, WEST))
			var/turf/neighbor = get_step(footprint_turf, direction)
			if(!neighbor || (neighbor in footprint) || neighbor.density || neighbor.opacity || neighbor.acoustic_portal_boundary)
				continue
			if(get_acoustic_door_on_turf(neighbor))
				continue
			var/datum/acoustic_room_profile/neighbor_profile = get_room_profile(neighbor)
			if(!neighbor_profile)
				continue
			var/profile_index = candidate_profiles.Find(neighbor_profile)
			var/datum/acoustic_compartment/neighbor_compartment = compartment_by_turf[neighbor]
			if(!profile_index)
				candidate_profiles += neighbor_profile
				candidate_counts += 1
				candidate_compartment_sizes += neighbor_compartment ? neighbor_compartment.room_size : 1
			else
				candidate_counts[profile_index]++
				if(neighbor_compartment && neighbor_compartment.room_size > candidate_compartment_sizes[profile_index])
					candidate_compartment_sizes[profile_index] = neighbor_compartment.room_size
	var/best_index = 0
	if(length(candidate_profiles))
		for(var/index in 1 to length(candidate_profiles))
			if(!best_index || candidate_counts[index] > candidate_counts[best_index] || (candidate_counts[index] == candidate_counts[best_index] && candidate_compartment_sizes[index] > candidate_compartment_sizes[best_index]))
				best_index = index
	get_or_create_acoustic_portal(portal_turf)
	return best_index ? candidate_profiles[best_index] : null

/// Selects the nearest physical room around the complete portal footprint. This avoids
/// choosing a different room solely because a 2x1 airlock sound was sourced on its leaf tile.
/datum/acoustic_system/proc/get_portal_endpoint_profile_for_listener(turf/portal_turf, turf/listener_turf)
	if(!portal_turf || !listener_turf)
		return
	var/list/footprint = get_acoustic_portal_footprint(portal_turf)
	var/datum/acoustic_room_profile/best_profile
	var/best_distance = INFINITY
	for(var/turf/footprint_turf as anything in footprint)
		for(var/direction in list(NORTH, EAST, SOUTH, WEST))
			var/turf/neighbor = get_step(footprint_turf, direction)
			if(!neighbor || (neighbor in footprint) || neighbor.density || neighbor.opacity || neighbor.acoustic_portal_boundary)
				continue
			if(get_acoustic_door_on_turf(neighbor))
				continue
			var/candidate_distance = get_dist_euclidean(neighbor, listener_turf)
			if(candidate_distance < best_distance)
				var/datum/acoustic_room_profile/candidate_profile = get_room_profile(neighbor)
				if(candidate_profile)
					best_distance = candidate_distance
					best_profile = candidate_profile
	return best_profile

/// Rebuilds portal endpoints from the current adjacent compartment assignments.
/// This is called only during portal creation/resolution, never on the gunfire hot path.
/datum/acoustic_system/proc/refresh_acoustic_portal_endpoints(datum/acoustic_portal/portal)
	if(!portal || !portal.portal_turf)
		return
	// A corrupted/stale endpoint field must never be treated as a compartment datum.
	// Keep the fields as explicit lists and use List.Add() rather than datum += datum.
	var/portal_compartments_value = portal.connected_compartments
	if(!islist(portal_compartments_value))
		portal_compartments_value = list()
		portal.connected_compartments = portal_compartments_value
	var/list/portal_compartments = portal_compartments_value
	for(var/datum/acoustic_compartment/old_compartment as anything in portal_compartments)
		if(old_compartment && islist(old_compartment.portals))
			old_compartment.portals -= portal
	portal_compartments.Cut()
	var/list/footprint = portal.portal_footprint
	if(!islist(footprint) || !length(footprint))
		footprint = get_acoustic_portal_footprint(portal.portal_turf)
		portal.portal_footprint = footprint
	for(var/turf/footprint_turf as anything in footprint)
		for(var/direction in list(NORTH, EAST, SOUTH, WEST))
			var/turf/neighbor = get_step(footprint_turf, direction)
			if(!neighbor || (neighbor in footprint) || neighbor.density || neighbor.opacity || neighbor.acoustic_portal_boundary)
				continue
			if(get_acoustic_door_on_turf(neighbor))
				continue
			get_room_profile(neighbor)
			var/datum/acoustic_compartment/neighbor_compartment = compartment_by_turf[neighbor]
			if(!neighbor_compartment || (neighbor_compartment in portal_compartments))
				continue
			portal_compartments.Add(neighbor_compartment)
			var/compartment_portals_value = neighbor_compartment.portals
			if(!islist(compartment_portals_value))
				compartment_portals_value = list()
				neighbor_compartment.portals = compartment_portals_value
			var/list/compartment_portals = compartment_portals_value
			if(!(portal in compartment_portals))
				compartment_portals.Add(portal)

/// Computes a portal's effective three-band transmission from its leaf, clear aperture,
/// and fixed obstruction estimate. These values are consumed by boundary propagation.
/datum/acoustic_system/proc/update_acoustic_portal_transmission(datum/acoustic_portal/portal)
	if(!portal)
		return
	var/list/base_transmission = list(1, 1, 1)
	if(portal.door)
		var/list/host_door_transmission = get_host_adapter().get_closed_door_acoustic_transmission(portal.door)
		if(portal.door.acoustic_transmission)
			base_transmission = portal.door.acoustic_transmission.Copy()
		else if(islist(host_door_transmission) && length(host_door_transmission) >= 3)
			base_transmission = host_door_transmission
		else if(portal.door.density && portal.door.anchored)
			base_transmission = list(0.72, 0.46, 0.22)
	var/aperture = clamp(portal.aperture_fraction, 0, 1)
	var/obstruction = clamp(portal.obstruction_fraction, 0, 0.9)
	var/low_aperture_factor = 0.12 + (0.88 * aperture)
	var/mid_aperture_factor = 0.04 + (0.96 * aperture)
	var/high_aperture_factor = 0.01 + (0.99 * aperture)
	var/low_obstruction_factor = 1 - (0.55 * obstruction)
	var/mid_obstruction_factor = 1 - (0.75 * obstruction)
	var/high_obstruction_factor = 1 - (0.90 * obstruction)
	portal.transmission = list(
		clamp(base_transmission[1] * low_aperture_factor * low_obstruction_factor, 0, 1),
		clamp(base_transmission[2] * mid_aperture_factor * mid_obstruction_factor, 0, 1),
		clamp(base_transmission[3] * high_aperture_factor * high_obstruction_factor, 0, 1),
	)

/// Returns a cached doorway connection. Manual-profile compartments are first-class endpoints;
/// they retain their own room identity while the portal connects them acoustically.
/datum/acoustic_system/proc/get_or_create_acoustic_portal(turf/portal_turf)
	if(!portal_turf)
		return
	var/turf/canonical_turf = get_acoustic_portal_anchor_turf(portal_turf)
	if(!canonical_turf)
		return
	var/datum/acoustic_portal/cached_portal = portal_by_turf[canonical_turf]
	if(cached_portal)
		refresh_acoustic_portal_endpoints(cached_portal)
		return cached_portal
	var/atom/movable/portal_door = get_acoustic_door_on_turf(canonical_turf)
	if(!portal_door && !canonical_turf.acoustic_portal_boundary)
		return
	var/datum/acoustic_portal/new_portal = new
	new_portal.portal_turf = canonical_turf
	new_portal.door = portal_door
	new_portal.portal_footprint = get_acoustic_portal_footprint(canonical_turf)
	if(portal_door)
		new_portal.state = portal_door.density ? "closed" : "open"
		new_portal.aperture_fraction = portal_door.density ? 0.05 : 1
	else
		new_portal.state = "destroyed_opening"
		new_portal.aperture_fraction = 1
	new_portal.aperture_area = length(new_portal.portal_footprint)
	var/obstruction_count = 0
	for(var/turf/footprint_turf as anything in new_portal.portal_footprint)
		for(var/atom/movable/portal_blocker as anything in footprint_turf)
			if(portal_blocker == portal_door || get_acoustic_door_component(portal_blocker) == portal_door || !portal_blocker.density || portal_blocker.acoustic_transmission || !get_host_adapter().is_structure_or_machinery(portal_blocker))
				continue
			if(get_host_adapter().is_window(portal_blocker))
				continue // Windows are attenuated by the route-edge resolver, not the aperture estimate.
			obstruction_count++
	new_portal.obstruction_fraction = min(obstruction_count * 0.25, 0.75)
	new_portal.aperture_area *= (1 - new_portal.obstruction_fraction)
	update_acoustic_portal_transmission(new_portal)
	portal_by_turf[canonical_turf] = new_portal
	refresh_acoustic_portal_endpoints(new_portal)
	clear_listener_reverb_cache_for_portal(new_portal)
	acoustic_portals_created++
	return new_portal

/datum/acoustic_system/proc/invalidate_acoustic_portals_near(turf/changed_turf)
	if(!changed_turf)
		return
	var/list/possible_portal_turfs = list(changed_turf)
	for(var/direction in list(NORTH, EAST, SOUTH, WEST))
		var/turf/neighbor = get_step(changed_turf, direction)
		if(neighbor)
			possible_portal_turfs += neighbor
	for(var/turf/possible_portal_turf as anything in possible_portal_turfs)
		var/datum/acoustic_portal/old_portal = portal_by_turf[possible_portal_turf]
		if(old_portal)
			clear_listener_reverb_cache_for_portal(old_portal)
			for(var/datum/acoustic_compartment/connected_compartment as anything in old_portal.connected_compartments)
				if(connected_compartment)
					connected_compartment.portals_discovered = FALSE
			portal_by_turf -= possible_portal_turf
			qdel(old_portal)

/datum/acoustic_system/proc/get_or_create_environment_room_profile(sound_environment)
	var/cache_key = "environment_[sound_environment]"
	var/datum/acoustic_room_profile/profile = room_profiles[cache_key]
	if(profile)
		return profile
	if(!profile)
		profile = new /datum/acoustic_room_profile
		profile.sound_environment = sound_environment
		// Legacy area reverb presets give useful defaults without requiring map edits.
		// Keep per-tile transmission neutral; geometry supplies obstruction separately.
		profile.low_band_transmission = 1
		profile.mid_band_transmission = 1
		profile.high_band_transmission = 1
		if(sound_environment == SOUND_ENVIRONMENT_BATHROOM)
			profile.custom_sound_environment = get_custom_room_environment(sound_environment)
		// Every native environment gets its own physical-room response. The
		// client's native BYOND preset remains authoritative for reverb unless
		// a deliberately authored custom array is supplied (currently bathroom).
		switch(sound_environment)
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
	return profile

/datum/acoustic_system/proc/get_room_profile(turf/room_turf)
	if(!room_turf)
		return
	// Solid architectural turfs have no room volume and must never acquire their
	// own cached room profile or trigger automatic compartment/forest generation.
	// A sound emitted from a wall-mounted source may borrow a neighboring room
	// profile transiently; the wall itself is not inserted into any acoustic cache.
	if(room_turf.density || room_turf.opacity || istype(room_turf, /turf/closed))
		var/static/list/solid_turf_profile_directions = list(NORTH, EAST, SOUTH, WEST)
		for(var/direction in solid_turf_profile_directions)
			var/turf/adjacent_room_turf = get_step(room_turf, direction)
			if(!is_room_scan_turf(adjacent_room_turf))
				continue
			var/datum/acoustic_room_profile/adjacent_room_profile = get_room_profile(adjacent_room_turf)
			if(adjacent_room_profile)
				return adjacent_room_profile
		return null
	var/datum/acoustic_room_profile/cached_turf_profile = room_profile_by_turf[room_turf]
	if(cached_turf_profile)
		// Preserve the hot path: once physical topology and the turf's effective
		// profile are cached, ordinary sound playback must not re-resolve area fields.
		if(compartment_by_turf[room_turf] || !is_room_scan_turf(room_turf))
			return cached_turf_profile
		// A legacy profile-only cache can exist before compartment discovery. Rebuild
		// topology when explicit map settings, an override, or automatic profiling require it.
		var/area/cached_area = get_area(room_turf)
		var/cached_profile_path = get_explicit_acoustic_profile_path(room_turf)
		var/cached_area_environment = get_host_adapter().get_area_acoustic_environment(cached_area)
		var/is_cached_override = get_host_adapter().is_area_environment_override(cached_area)
		var/is_physical_cached_environment = cached_area_environment >= SOUND_ENVIRONMENT_GENERIC && cached_area_environment <= SOUND_ENVIRONMENT_UNDERWATER
		if(cached_profile_path || is_cached_override || room_turf.acoustic_auto_profile || (cached_area && cached_area.acoustic_auto_profile) || get_host_adapter().is_reservation_turf(room_turf) || cached_area_environment == SOUND_ENVIRONMENT_NONE || is_physical_cached_environment)
			assign_automatic_room_profile(room_turf)
			var/datum/acoustic_room_profile/rebuilt_turf_profile = room_profile_by_turf[room_turf]
			return rebuilt_turf_profile ? rebuilt_turf_profile : cached_turf_profile
		return cached_turf_profile

	var/profile_path = get_explicit_acoustic_profile_path(room_turf)
	if(profile_path)
		// Manual profiles override acoustic character only. Compartment discovery
		// assigns the explicit profile to every member turf without splitting topology.
		if(!ispath(profile_path, /datum/acoustic_room_profile))
			profile_path = /datum/acoustic_room_profile/station
		if(!compartment_by_turf[room_turf])
			assign_automatic_room_profile(room_turf)
		var/datum/acoustic_room_profile/explicit_profile = room_profile_by_turf[room_turf]
		if(!explicit_profile)
			explicit_profile = room_profiles[profile_path]
			if(!explicit_profile)
				explicit_profile = new profile_path
				room_profiles[profile_path] = explicit_profile
			room_profile_by_turf[room_turf] = explicit_profile
		return explicit_profile

	var/area/room_area = get_area(room_turf)
	var/room_environment = get_host_adapter().get_area_acoustic_environment(room_area)
	if(get_host_adapter().is_area_environment_override(room_area))
		// Environment overrides change room character, never physical topology.
		// cache_acoustic_compartment assigns the effective override to all member turfs
		// in the area so later playback can use the normal constant-time cache path.
		if(!compartment_by_turf[room_turf])
			assign_automatic_room_profile(room_turf)
		var/datum/acoustic_room_profile/override_profile = room_profile_by_turf[room_turf]
		if(override_profile)
			return override_profile
		override_profile = get_or_create_environment_room_profile(room_environment)
		room_profile_by_turf[room_turf] = override_profile
		return override_profile

	var/has_door = room_turf.acoustic_portal_boundary || get_acoustic_door_on_turf(room_turf)
	if(has_door)
		var/datum/acoustic_room_profile/portal_profile = get_portal_room_profile(room_turf)
		if(portal_profile)
			return portal_profile

	// AUTO and HINT both use geometry-first classification. AUTO retains the
	// legacy area.sound_environment context; HINT uses acoustic_environment.
	var/is_physical_room_environment = room_environment >= SOUND_ENVIRONMENT_GENERIC && room_environment <= SOUND_ENVIRONMENT_UNDERWATER
	if(room_turf.acoustic_auto_profile || (room_area && room_area.acoustic_auto_profile) || get_host_adapter().is_reservation_turf(room_turf) || room_environment == SOUND_ENVIRONMENT_NONE || is_physical_room_environment)
		return assign_automatic_room_profile(room_turf)

	var/datum/acoustic_room_profile/profile = get_or_create_environment_room_profile(room_environment)
	room_profile_by_turf[room_turf] = profile
	return profile

/// Resolve the explicit profile path that owns a manually designated turf.
/datum/acoustic_system/proc/get_explicit_acoustic_profile_path(turf/sample_turf)
	if(!sample_turf)
		return
	if(sample_turf.acoustic_room_profile)
		return sample_turf.acoustic_room_profile
	var/area/sample_area = get_area(sample_turf)
	return sample_area ? sample_area.acoustic_room_profile : null

/// Manual profiles are per-turf acoustic overrides. They deliberately do not create
/// compartments; physical topology is discovered independently by assign_automatic_room_profile().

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
		// assignment below can replace it with a geometry-derived acoustic compartment.
		if(!compartment_by_turf[room_turf])
			room_profile_by_turf -= room_turf
			reflection_gain_cache -= room_turf
	var/processed = 0
	for(var/turf/room_turf as anything in room_turfs)
		if(!room_turf || room_profile_by_turf[room_turf])
			continue
		// Explicit profiles still participate in the generated physical topology.
		// cache_acoustic_compartment() preserves their per-turf acoustic override.
		assign_automatic_room_profile(room_turf, footprint)
		processed++
		if(!(processed % 128))
			CHECK_TICK

/// Build one acoustic compartment and assign its measured profile to every member turf.
/datum/acoustic_system/proc/assign_automatic_room_profile(turf/sample_turf, list/footprint)
	if(!sample_turf)
		return
	var/datum/acoustic_room_profile/cached_profile = room_profile_by_turf[sample_turf]
	var/datum/acoustic_compartment/existing_compartment = compartment_by_turf[sample_turf]
	if(existing_compartment)
		if(cached_profile)
			return cached_profile
		if(existing_compartment.profile)
			room_profile_by_turf[sample_turf] = existing_compartment.profile
			return existing_compartment.profile
	// A cached profile alone is not evidence that physical topology was built.
	// Continue through geometry discovery when compartment_by_turf has no entry.
	var/list/region_turfs = list()
	var/list/area_environment_counts = list()
	var/list/surface_counts = list()
	var/tree_count = 0
	var/bush_count = 0
	var/vegetation_score = 0
	var/furniture_score = 0
	var/list/furniture_categories = list()
	var/has_seating_category = FALSE
	var/has_sleeping_category = FALSE
	var/has_table_category = FALSE
	var/has_storage_category = FALSE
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
		var/current_area_environment = get_host_adapter().get_area_acoustic_environment(current_area)
		var/surface_key = get_host_adapter().get_surface_class(current_turf)
		var/previous_surface_count = surface_counts[surface_key]
		surface_counts[surface_key] = previous_surface_count ? previous_surface_count + 1 : 1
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

		var/turf/above_turf = get_host_adapter().get_turf_above(current_turf)
		// A missing turf above is not evidence of an open ceiling. Single-Z lazy
		// templates and reserved map blocks commonly have no allocated upper Z
		// level even when the room is fully enclosed. Only explicit transparency
		// or an actual space turf above contributes to open-ceiling geometry.
		if(get_host_adapter().is_transparent_turf(current_turf) || (above_turf && get_host_adapter().is_space_turf(above_turf)))
			open_ceiling_tiles++
		if(above_turf && (get_host_adapter().has_vertical_acoustic_link(current_turf) || get_host_adapter().has_vertical_acoustic_link(above_turf) || get_host_adapter().is_transparent_turf(current_turf) || get_host_adapter().is_transparent_turf(above_turf)))
			if((!footprint || footprint[above_turf]) && !visited[above_turf] && is_room_scan_turf(above_turf))
				visited[above_turf] = TRUE
				queue += above_turf
		var/turf/below_turf = get_host_adapter().get_turf_below(current_turf)
		if(below_turf && (get_host_adapter().has_vertical_acoustic_link(current_turf) || get_host_adapter().has_vertical_acoustic_link(below_turf) || get_host_adapter().is_transparent_turf(current_turf) || get_host_adapter().is_transparent_turf(below_turf)))
			if((!footprint || footprint[below_turf]) && !visited[below_turf] && is_room_scan_turf(below_turf))
				visited[below_turf] = TRUE
				queue += below_turf

		if(!(length(region_turfs) % 128))
			CHECK_TICK

	if(!length(region_turfs))
		// A sound can originate on a wall or dense fixture, but that tile is not
		// room volume. Resolve its acoustic character from an adjacent traversable
		// room tile without creating a one-tile compartment inside the obstruction.
		for(var/direction in cardinal_directions)
			var/turf/adjacent_room_turf = get_step(sample_turf, direction)
			if(!is_room_scan_turf(adjacent_room_turf))
				continue
			var/datum/acoustic_room_profile/adjacent_profile = get_room_profile(adjacent_room_turf)
			if(adjacent_profile)
				room_profile_by_turf[sample_turf] = adjacent_profile
				return adjacent_profile
		// Isolated solid turfs have no room volume and must not enter compartment
		// or forest-zone accounting. Keep only a lightweight profile cache.
		var/auto_profile_path = infer_room_profile(sample_turf)
		var/datum/acoustic_room_profile/solid_turf_profile = room_profiles[auto_profile_path]
		if(!solid_turf_profile)
			solid_turf_profile = new auto_profile_path
			room_profiles[auto_profile_path] = solid_turf_profile
		room_profile_by_turf[sample_turf] = solid_turf_profile
		return solid_turf_profile

	var/room_size = length(region_turfs)
	var/room_area_tiles = max((max_x - min_x + 1) * (max_y - min_y + 1), 1)
	var/wall_ratio = wall_faces / max(room_size * 4, 1)
	var/open_ceiling_ratio = open_ceiling_tiles / room_size
	var/aspect_ratio = max((max_x - min_x + 1) / max(max_y - min_y + 1, 1), (max_y - min_y + 1) / max(max_x - min_x + 1, 1))
	// This gate is independent of furniture evidence. Since the final domestic
	// decision requires all four conditions, evaluating furniture outside this
	// envelope cannot change the selected profile and is wasted work.
	var/furniture_architecture_compatible = room_size <= living_room_max_room_size && aspect_ratio <= living_room_max_aspect_ratio && wall_ratio >= living_room_min_wall_ratio && open_ceiling_ratio < 0.45
	if(furniture_architecture_compatible)
		room_furniture_regions_evaluated++
	else
		room_furniture_regions_skipped++
	for(var/turf/content_turf as anything in region_turfs)
		var/list/content_summary = get_room_content_summary(content_turf, furniture_architecture_compatible)
		var/current_tree_count = content_summary["tree"]
		var/current_bush_count = content_summary["bush"]
		tree_count += current_tree_count
		bush_count += current_bush_count
		vegetation_score += current_tree_count * tree_vegetation_score + current_bush_count * bush_vegetation_score
		if(!furniture_architecture_compatible)
			continue
		var/has_furniture_on_turf = FALSE
		var/current_sofa_count = content_summary["sofa"]
		var/current_bed_count = content_summary["bed"]
		var/current_chair_count = content_summary["chair"]
		var/current_table_count = content_summary["table"]
		var/current_dresser_count = content_summary["dresser"]
		if(current_sofa_count)
			has_furniture_on_turf = TRUE
			furniture_score += current_sofa_count * sofa_furniture_score
			if(!has_seating_category)
				furniture_categories += "seating"
				has_seating_category = TRUE
		if(current_bed_count)
			has_furniture_on_turf = TRUE
			furniture_score += current_bed_count * bed_furniture_score
			if(!has_sleeping_category)
				furniture_categories += "sleeping"
				has_sleeping_category = TRUE
		if(current_chair_count)
			has_furniture_on_turf = TRUE
			furniture_score += current_chair_count * chair_furniture_score
			if(!has_seating_category)
				furniture_categories += "seating"
				has_seating_category = TRUE
		if(current_table_count)
			has_furniture_on_turf = TRUE
			furniture_score += current_table_count * table_furniture_score
			if(!has_table_category)
				furniture_categories += "table"
				has_table_category = TRUE
		if(current_dresser_count)
			has_furniture_on_turf = TRUE
			furniture_score += current_dresser_count * storage_furniture_score
			if(!has_storage_category)
				furniture_categories += "storage"
				has_storage_category = TRUE
		if(has_furniture_on_turf)
			furniture_turf_count++
			if(!furniture_min_x)
				furniture_min_x = content_turf.x
				furniture_max_x = content_turf.x
				furniture_min_y = content_turf.y
				furniture_max_y = content_turf.y
			else
				furniture_min_x = min(furniture_min_x, content_turf.x)
				furniture_max_x = max(furniture_max_x, content_turf.x)
				furniture_min_y = min(furniture_min_y, content_turf.y)
				furniture_max_y = max(furniture_max_y, content_turf.y)
	var/grass_coverage = (surface_counts["grass"] ? surface_counts["grass"] : 0) / max(room_size, 1)
	var/carpet_coverage = (surface_counts["carpet"] ? surface_counts["carpet"] : 0) / max(room_size, 1)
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
	var/furniture_cluster_is_distributed = furniture_cluster_area_ratio >= living_room_min_cluster_area_ratio && furniture_turf_ratio >= living_room_min_furnished_turf_ratio && furniture_cluster_density >= 0.08 && furniture_cluster_aspect_ratio <= 2.5
	var/furniture_score_threshold = max(living_room_min_furniture_score, room_size * living_room_furniture_score_per_turf)
	var/furniture_classification_accepted = furniture_score >= furniture_score_threshold && furniture_category_count >= living_room_min_furniture_categories && furniture_architecture_compatible && furniture_cluster_is_distributed
	var/furniture_classification_reason = furniture_architecture_compatible ? "rejected: furnishing score below threshold" : "rejected: architecture is not a compact enclosed domestic space"
	if(furniture_architecture_compatible && furniture_score >= furniture_score_threshold)
		if(furniture_category_count < living_room_min_furniture_categories)
			furniture_classification_reason = "rejected: insufficient category diversity"
		else if(!furniture_cluster_is_distributed)
			furniture_classification_reason = "rejected: furniture is sparse or localized within the region"
		else
			furniture_classification_reason = "accepted: score, diversity, architecture, and distribution passed"
	var/profile_path = /datum/acoustic_room_profile/general_room
	var/classification_reason = "general enclosed geometry"
	// Prioritize compact geometry before missing-ceiling inference. Single-z
	// generated maps have no upper reservation turf even for small indoor rooms.
	if(room_size >= 8 && aspect_ratio >= 2.4 && wall_ratio >= 0.08)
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
	else if(room_size >= 64 && wall_ratio < 0.32 && open_ceiling_ratio < 0.45)
		profile_path = /datum/acoustic_room_profile/large_hangar
		classification_reason = "large enclosed volume with limited surface subdivision; long decay potential"
	else if(open_faces && room_area_tiles <= room_size * 2 && wall_ratio < 0.25)
		profile_path = /datum/acoustic_room_profile/open_space
		classification_reason = "open footprint boundary and low wall ratio"

	// Strong natural vegetation is independent evidence of an outdoor forest.
	// Do not require the grass turf subtype here: custom map grass/ground turfs
	// may not be represented by the adapter's normalized surface class. Requiring
	// a large, non-domestic, low-wall region prevents ordinary indoor plants from
	// overriding compact rooms. This check must precede the open-space-only branch,
	// because single-Z outdoor maps can otherwise look like large enclosed volumes.
	var/vegetation_object_count = tree_count + bush_count
	var/vegetation_object_density = vegetation_object_count / max(room_size, 1)
	var/is_dense_outdoor_vegetation = room_size >= 64 && wall_ratio < 0.32 && vegetation_score_per_turf >= forest_min_vegetation_score_per_turf && vegetation_object_density >= 0.12
	if(is_dense_outdoor_vegetation && !furniture_architecture_compatible)
		profile_path = /datum/acoustic_room_profile/forest
		classification_reason = "large low-wall region with dense vegetation; [tree_count] trees, [bush_count] bushes, density [round(vegetation_object_density * 100, 0.1)]%"
	// Surface and contents evidence refines geometry-derived candidates.
	// A less densely vegetated forest still requires grass coverage and the original score threshold.
	else if(profile_path == /datum/acoustic_room_profile/open_space)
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
	else if(furniture_classification_accepted)
		// The domestic test already verifies compact, enclosed, non-corridor architecture.
		// Do not discard a successful furnishing result merely because the first geometry
		// pass tentatively called the same region a large enclosed volume.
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
	return cache_acoustic_compartment(region_turfs, profile_path, classification_reason, wall_ratio, open_ceiling_ratio, aspect_ratio, area_environment, surface_counts, tree_count, bush_count, vegetation_score, furniture_score, furniture_categories, furniture_turf_count, furniture_cluster_area_ratio, furniture_cluster_density, furniture_cluster_aspect_ratio, furniture_classification_accepted, furniture_classification_reason)

/// Returns whether a turf can be part of an acoustically connected room.
/datum/acoustic_system/proc/is_room_scan_turf(turf/room_turf)
	if(!room_turf || room_turf.density || room_turf.opacity || room_turf.acoustic_portal_boundary || istype(room_turf, /turf/closed))
		return FALSE
	for(var/atom/movable/barrier as anything in room_turf)
		// A door is an acoustic portal, not part of either room's architectural
		// footprint. Exclude its turf from room designation even while the door is
		// open; otherwise flood-fill crosses the doorway and merges both rooms'
		// turf, furniture, and surface evidence into one shared profile. The sound
		// propagation graph still sees the door's actual density/transmission state,
		// so an open door remains acoustically connected without merging identities.
		if(get_acoustic_door_component(barrier))
			return FALSE
		if(barrier.density && barrier.anchored && get_host_adapter().is_structure(barrier) && !is_acoustic_room_content_object(barrier))
			return FALSE
	return TRUE

/// Defers expensive forest zoning so lazy room discovery does not stall the caller.
/datum/acoustic_system/proc/queue_forest_acoustic_zone_build(datum/acoustic_compartment/compartment)
	if(!compartment || compartment.forest_zones_build_queued || compartment.forest_zones_built)
		return
	compartment.forest_zones_build_queued = TRUE
	addtimer(CALLBACK(src, PROC_REF(build_forest_acoustic_zones), compartment), 1)

/// Builds adaptive forest zones from bounded, barrier-respecting local vegetation samples.
/// Vegetation influence is propagated outward from vegetation-bearing turfs rather than
/// running a neighborhood search from every turf. Adjacent equal-profile turfs are merged.
/// The domain is restricted to this physical compartment, so excluded walls/doors stop
/// environmental influence without changing sound propagation or portal connectivity.
/datum/acoustic_system/proc/build_forest_acoustic_zones(datum/acoustic_compartment/compartment)
	if(!compartment)
		return
	compartment.forest_zones_build_queued = FALSE
	if(compartment.forest_zones_built || !compartment.profile || compartment.profile.type != /datum/acoustic_room_profile/forest || compartment.room_size < 64)
		return
	// If topology was invalidated before this deferred job ran, discard it.
	if(!length(compartment.turfs) || compartment_by_turf[compartment.turfs[1]] != compartment)
		return
	var/list/domain_turfs = list()
	var/list/vegetation_summary_by_turf = list()
	var/list/vegetation_source_turfs = list()
	var/list/cave_terrain_source_turfs = list()
	var/list/tree_influence_by_turf = list()
	var/list/bush_influence_by_turf = list()
	var/list/cave_terrain_influence_by_turf = list()
	for(var/turf/domain_turf as anything in compartment.turfs)
		// Manual turf and area profiles are not candidates for automatic forest refinement.
		if(get_explicit_acoustic_profile_path(domain_turf))
			continue
		var/area/domain_area = get_area(domain_turf)
		if(get_host_adapter().is_area_environment_override(domain_area))
			continue
		domain_turfs[domain_turf] = TRUE
		tree_influence_by_turf[domain_turf] = 0
		bush_influence_by_turf[domain_turf] = 0
		cave_terrain_influence_by_turf[domain_turf] = 0
		if(get_host_adapter().is_cave_terrain_turf(domain_turf))
			cave_terrain_source_turfs += domain_turf
		var/list/content_summary = get_room_content_summary(domain_turf, FALSE)
		var/tree_count = content_summary["tree"]
		var/bush_count = content_summary["bush"]
		vegetation_summary_by_turf[domain_turf] = list(tree_count, bush_count)
		if(tree_count || bush_count)
			vegetation_source_turfs += domain_turf
	if(!length(domain_turfs))
		return

	// The maximum Manhattan-radius-4 weight is constant. Treating excluded/out-of-domain
	// turfs as zero evidence is intentional: vegetation cannot leak through a wall or door.
	var/influence_radius = 4
	var/max_sample_weight = 1 + (4 / 2) + (8 / 3) + (12 / 4) + (16 / 5)
	var/source_budget_counter = 0
	for(var/turf/vegetation_source as anything in vegetation_source_turfs)
		source_budget_counter++
		if(!(source_budget_counter % 16))
			CHECK_TICK
		var/list/source_counts = vegetation_summary_by_turf[vegetation_source]
		var/list/influence_frontier = list(vegetation_source)
		var/list/influence_distance_by_turf = list()
		influence_distance_by_turf[vegetation_source] = 0
		var/influence_frontier_index = 1
		while(influence_frontier_index <= length(influence_frontier))
			if(!(influence_frontier_index % 32))
				CHECK_TICK
			var/turf/influence_turf = influence_frontier[influence_frontier_index]
			influence_frontier_index++
			var/influence_distance = influence_distance_by_turf[influence_turf]
			var/influence_weight = 1 / (1 + influence_distance)
			tree_influence_by_turf[influence_turf] += source_counts[1] * influence_weight
			bush_influence_by_turf[influence_turf] += source_counts[2] * influence_weight
			if(influence_distance >= influence_radius)
				continue
			for(var/influence_direction in GLOB.cardinals)
				var/turf/influence_neighbor = get_step(influence_turf, influence_direction)
				if(!influence_neighbor || !domain_turfs[influence_neighbor] || !isnull(influence_distance_by_turf[influence_neighbor]))
					continue
				influence_distance_by_turf[influence_neighbor] = influence_distance + 1
				influence_frontier += influence_neighbor

	// Geological evidence is propagated through the same compartment-restricted
	// cardinal domain. This distinguishes vegetation-rich cave floors from outdoor
	// forest and prevents the vegetation score alone from deciding the biome.
	var/cave_source_budget_counter = 0
	for(var/turf/cave_source as anything in cave_terrain_source_turfs)
		cave_source_budget_counter++
		if(!(cave_source_budget_counter % 16))
			CHECK_TICK
		var/list/cave_frontier = list(cave_source)
		var/list/cave_distance_by_turf = list()
		cave_distance_by_turf[cave_source] = 0
		var/cave_frontier_index = 1
		while(cave_frontier_index <= length(cave_frontier))
			if(!(cave_frontier_index % 32))
				CHECK_TICK
			var/turf/cave_influence_turf = cave_frontier[cave_frontier_index]
			cave_frontier_index++
			var/cave_distance = cave_distance_by_turf[cave_influence_turf]
			cave_terrain_influence_by_turf[cave_influence_turf] += 1 / (1 + cave_distance)
			if(cave_distance >= influence_radius)
				continue
			for(var/cave_direction in GLOB.cardinals)
				var/turf/cave_neighbor = get_step(cave_influence_turf, cave_direction)
				if(!cave_neighbor || !domain_turfs[cave_neighbor] || !isnull(cave_distance_by_turf[cave_neighbor]))
					continue
				cave_distance_by_turf[cave_neighbor] = cave_distance + 1
				cave_frontier += cave_neighbor

	var/list/local_profile_by_turf = list()
	var/list/local_vegetation_density_by_turf = list()
	var/list/local_grass_coverage_by_turf = list()
	var/classification_budget_counter = 0
	for(var/turf/classify_turf as anything in domain_turfs)
		classification_budget_counter++
		if(!(classification_budget_counter % 128))
			CHECK_TICK
		var/tree_influence = tree_influence_by_turf[classify_turf]
		var/bush_influence = bush_influence_by_turf[classify_turf]
		var/vegetation_density = (tree_influence + bush_influence) / max_sample_weight
		var/vegetation_score_per_turf = (tree_influence * tree_vegetation_score + bush_influence * bush_vegetation_score) / max_sample_weight
		var/cave_terrain_density = cave_terrain_influence_by_turf[classify_turf] / max_sample_weight
		var/grass_coverage = (get_host_adapter().get_surface_class(classify_turf) == "grass") ? 1 : 0
		var/local_profile_path = /datum/acoustic_room_profile/open_space
		// A strong local concentration of natural geological turf wins over
		// vegetation. At the cave mouth, the intermediate geological band becomes
		// forest_edge; deeper cave interiors remain cave even when bushes/trees are
		// placed on the floor. The domain is compartment-bounded, so walls remain
		// hard stops for this contextual classification.
		if(get_host_adapter().is_cave_terrain_turf(classify_turf) || cave_terrain_density >= 0.30)
			local_profile_path = /datum/acoustic_room_profile/cave
		else if(cave_terrain_density >= 0.10 && (vegetation_density >= 0.025 || grass_coverage))
			local_profile_path = /datum/acoustic_room_profile/forest_edge
		else if(vegetation_density >= 0.18 && vegetation_score_per_turf >= forest_min_vegetation_score_per_turf)
			local_profile_path = /datum/acoustic_room_profile/forest
		else if(vegetation_density >= 0.055)
			local_profile_path = /datum/acoustic_room_profile/forest_edge
		else if(grass_coverage >= plain_min_grass_coverage)
			local_profile_path = /datum/acoustic_room_profile/plain
		local_profile_by_turf[classify_turf] = local_profile_path
		local_vegetation_density_by_turf[classify_turf] = vegetation_density
		local_grass_coverage_by_turf[classify_turf] = grass_coverage

	// Merge only cardinally adjacent turfs with identical local classifications.
	var/list/assigned_turfs = list()
	var/list/compartment_zones = list()
	var/zone_index = 0
	var/merge_budget_counter = 0
	for(var/turf/seed_turf as anything in domain_turfs)
		merge_budget_counter++
		if(!(merge_budget_counter % 128))
			CHECK_TICK
		if(assigned_turfs[seed_turf])
			continue
		var/zone_profile_path = local_profile_by_turf[seed_turf]
		if(!zone_profile_path)
			continue
		zone_index++
		var/list/component_turfs = list(seed_turf)
		var/list/zone_frontier = list(seed_turf)
		assigned_turfs[seed_turf] = TRUE
		var/zone_frontier_index = 1
		var/zone_tree_total = 0
		var/zone_bush_total = 0
		var/zone_vegetation_density_total = 0
		var/zone_grass_coverage_total = 0
		while(zone_frontier_index <= length(zone_frontier))
			if(!(zone_frontier_index % 128))
				CHECK_TICK
			var/turf/zone_current_turf = zone_frontier[zone_frontier_index]
			zone_frontier_index++
			var/list/zone_content_summary = vegetation_summary_by_turf[zone_current_turf]
			zone_tree_total += zone_content_summary[1]
			zone_bush_total += zone_content_summary[2]
			zone_vegetation_density_total += local_vegetation_density_by_turf[zone_current_turf]
			zone_grass_coverage_total += local_grass_coverage_by_turf[zone_current_turf]
			for(var/zone_direction in GLOB.cardinals)
				var/turf/zone_neighbor = get_step(zone_current_turf, zone_direction)
				if(!zone_neighbor || !domain_turfs[zone_neighbor] || assigned_turfs[zone_neighbor] || local_profile_by_turf[zone_neighbor] != zone_profile_path)
					continue
				assigned_turfs[zone_neighbor] = TRUE
				component_turfs += zone_neighbor
				zone_frontier += zone_neighbor
		var/component_count = max(length(component_turfs), 1)
		var/datum/acoustic_room_profile/zone_profile = room_profiles[zone_profile_path]
		if(!zone_profile)
			zone_profile = new zone_profile_path
			room_profiles[zone_profile_path] = zone_profile
		var/datum/acoustic_zone/zone = new
		zone.zone_id = "[compartment.compartment_id]_[zone_index]"
		zone.parent_compartment = compartment
		zone.profile = zone_profile
		zone.turfs = component_turfs
		zone.tree_count = round(zone_tree_total / component_count)
		zone.bush_count = round(zone_bush_total / component_count)
		zone.vegetation_density = zone_vegetation_density_total / component_count
		zone.grass_coverage = zone_grass_coverage_total / component_count
		zone.classification_reason = "barrier-aware vegetation/geology context; [zone_profile_path]"
		compartment_zones += zone
		for(var/turf/assigned_turf as anything in component_turfs)
			acoustic_zone_by_turf[assigned_turf] = zone
			room_profile_by_turf[assigned_turf] = zone_profile
			assigned_turf.auto_acoustic_sound_environment = zone_profile.sound_environment
		acoustic_zone_turfs_assigned += component_count
		acoustic_zones_built++
	acoustic_zones_by_compartment[compartment] = compartment_zones
	compartment.forest_zones_built = TRUE

/// Associates physical compartment membership with each discovered room tile; manual profile overrides remain per turf.
/datum/acoustic_system/proc/cache_acoustic_compartment(list/region_turfs, profile_path, classification_reason = "geometry fallback", wall_ratio = 0, open_ceiling_ratio = 0, aspect_ratio = 1, area_environment = SOUND_ENVIRONMENT_NONE, list/surface_counts = null, tree_count = 0, bush_count = 0, vegetation_score = 0, furniture_score = 0, list/furniture_categories = null, furniture_turf_count = 0, furniture_cluster_area_ratio = 0, furniture_cluster_density = 0, furniture_cluster_aspect_ratio = 1, furniture_classification_accepted = FALSE, furniture_classification_reason = "not evaluated")
	var/datum/acoustic_room_profile/profile = room_profiles[profile_path]
	if(!profile)
		profile = new profile_path
		room_profiles[profile_path] = profile
	var/datum/acoustic_compartment/compartment = new
	compartment.compartment_id = REF(compartment)
	compartment.turfs = region_turfs
	compartment.profile = profile
	compartment.room_size = length(region_turfs)
	compartment.classification_reason = classification_reason
	compartment.wall_ratio = wall_ratio
	compartment.open_ceiling_ratio = open_ceiling_ratio
	compartment.aspect_ratio = aspect_ratio
	compartment.area_environment = area_environment
	compartment.surface_counts = surface_counts ? surface_counts.Copy() : list()
	compartment.grass_coverage = (compartment.surface_counts["grass"] ? compartment.surface_counts["grass"] : 0) / max(compartment.room_size, 1)
	compartment.carpet_coverage = (compartment.surface_counts["carpet"] ? compartment.surface_counts["carpet"] : 0) / max(compartment.room_size, 1)
	compartment.wood_coverage = (compartment.surface_counts["wood"] ? compartment.surface_counts["wood"] : 0) / max(compartment.room_size, 1)
	compartment.concrete_coverage = (compartment.surface_counts["concrete"] ? compartment.surface_counts["concrete"] : 0) / max(compartment.room_size, 1)
	compartment.stone_coverage = (compartment.surface_counts["stone"] ? compartment.surface_counts["stone"] : 0) / max(compartment.room_size, 1)
	compartment.tree_count = tree_count
	compartment.bush_count = bush_count
	compartment.vegetation_score = vegetation_score
	compartment.furniture_score = furniture_score
	compartment.furniture_categories = furniture_categories ? furniture_categories.Copy() : list()
	compartment.furniture_category_count = length(compartment.furniture_categories)
	compartment.furniture_turf_count = furniture_turf_count
	compartment.furniture_cluster_area_ratio = furniture_cluster_area_ratio
	compartment.furniture_cluster_density = furniture_cluster_density
	compartment.furniture_cluster_aspect_ratio = furniture_cluster_aspect_ratio
	compartment.furniture_classification_accepted = furniture_classification_accepted
	compartment.furniture_classification_reason = furniture_classification_reason
	for(var/turf/room_turf as anything in region_turfs)
		var/datum/acoustic_room_profile/turf_profile = profile
		var/explicit_profile_path = get_explicit_acoustic_profile_path(room_turf)
		var/has_explicit_profile = !!explicit_profile_path
		if(has_explicit_profile)
			if(!ispath(explicit_profile_path, /datum/acoustic_room_profile))
				explicit_profile_path = /datum/acoustic_room_profile/station
			turf_profile = room_profiles[explicit_profile_path]
			if(!turf_profile)
				turf_profile = new explicit_profile_path
				room_profiles[explicit_profile_path] = turf_profile
		else
			var/area/turf_area = get_area(room_turf)
			if(get_host_adapter().is_area_environment_override(turf_area))
				var/override_environment = get_host_adapter().get_area_acoustic_environment(turf_area)
				turf_profile = get_or_create_environment_room_profile(override_environment)
		room_profile_by_turf[room_turf] = turf_profile
		compartment_by_turf[room_turf] = compartment
		if(!has_explicit_profile && turf_profile == profile)
			room_turf.auto_acoustic_sound_environment = profile.sound_environment
		else
			room_turf.auto_acoustic_sound_environment = SOUND_ENVIRONMENT_NONE
	// Forest refinement allocates several temporary turf-indexed lists and may
	// visit many vegetation sources. Never run it inline with a footstep or shot.
	if(profile_path == /datum/acoustic_room_profile/forest)
		queue_forest_acoustic_zone_build(compartment)
	automatic_compartments_assigned++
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
		if(neighbor.acoustic_portal_boundary)
			cardinal_barriers++
			continue
		for(var/atom/movable/barrier as anything in neighbor)
			// Door leaves are excluded from room flood-fill in both states. Treat
			// their turf as a stable architectural boundary here as well; otherwise
			// an event originating on the doorway itself changes from enclosed to
			// open-room classification when the door toggles density.
			if(get_acoustic_door_component(barrier) || (barrier.density && barrier.anchored && get_host_adapter().is_structure(barrier)))
				cardinal_barriers++
				break
	var/turf/above_turf = get_host_adapter().get_turf_above(sample_turf)
	// Single-z lazy templates have no reservation neighbor above them. In that
	// context, the top surface is exposed unless the surrounding walls enclose it.
	// No allocated turf above a single-Z reservation is not an open sky/ceiling.
	var/open_vertical = get_host_adapter().is_transparent_turf(sample_turf) || (above_turf && get_host_adapter().is_space_turf(above_turf))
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

/// Returns a custom EAX-style room response for cross-room blending.
/// Same-room playback continues to use the native BYOND preset. Values follow the 23-element
/// sound.environment format documented by the DM reference; these are authored approximations,
/// not measured impulse responses.
/datum/acoustic_system/proc/get_custom_room_environment(sound_environment)
	var/list/environment = list(7.5, 1, -1000, -100, 0, 1.49, 0.83, 1, -2602, 0.007, 200, 0.011, 0.25, 0, 0.25, 0, -5, 5000, 250, 0, 100, 100, 63)
	switch(sound_environment)
		if(SOUND_ENVIRONMENT_NONE, SOUND_ENVIRONMENT_DRUGGED, SOUND_ENVIRONMENT_DIZZY, SOUND_ENVIRONMENT_PSYCHOTIC)
			return null // These are not physical room responses. Perception effects are listener overrides.
		if(SOUND_ENVIRONMENT_GENERIC)
			environment[1] = 18
			environment[3] = -1800
			environment[4] = -1200
			environment[6] = 0.9
			environment[9] = -3200
			environment[11] = -1800
		if(SOUND_ENVIRONMENT_PADDED_CELL)
			environment[1] = 5
			environment[2] = 0.65
			environment[3] = -6200
			environment[4] = -5200
			environment[6] = 0.18
			environment[7] = 0.35
			environment[9] = -7000
			environment[11] = -8500
		if(SOUND_ENVIRONMENT_ROOM)
			environment[1] = 9
			environment[6] = 0.85
			environment[9] = -2600
			environment[11] = -1600
		if(SOUND_ENVIRONMENT_BATHROOM)
			return list(5, 0.9, -650, -450, -150, 0.7, 0.75, 1, -950, 0.004, -850, 0.008, 0.15, 0, 0.25, 0, -5, 5000, 250, 0, 90, 92, 63)
		if(SOUND_ENVIRONMENT_LIVINGROOM)
			environment[1] = 8
			environment[2] = 0.82
			environment[3] = -2300
			environment[4] = -2800
			environment[6] = 0.48
			environment[7] = 0.65
			environment[9] = -3500
			environment[11] = -4200
		if(SOUND_ENVIRONMENT_STONEROOM)
			environment[1] = 16
			environment[2] = 0.88
			environment[6] = 1.75
			environment[7] = 0.72
			environment[9] = -1700
			environment[11] = -900
		if(SOUND_ENVIRONMENT_AUDITORIUM)
			environment[1] = 42
			environment[6] = 3.2
			environment[7] = 0.78
			environment[9] = -1300
			environment[11] = -350
		if(SOUND_ENVIRONMENT_CONCERT_HALL)
			environment[1] = 58
			environment[2] = 0.96
			environment[6] = 4.6
			environment[7] = 0.82
			environment[9] = -1100
			environment[11] = 0
		if(SOUND_ENVIRONMENT_CAVE)
			environment[1] = 46
			environment[2] = 0.72
			environment[6] = 4.8
			environment[7] = 0.62
			environment[9] = -1000
			environment[11] = -250
			environment[13] = 0.19
			environment[14] = 0.24
		if(SOUND_ENVIRONMENT_ARENA)
			environment[1] = 56
			environment[6] = 3.9
			environment[9] = -1400
			environment[11] = -450
		if(SOUND_ENVIRONMENT_HANGAR)
			environment[1] = 62
			environment[6] = 3.6
			environment[7] = 0.72
			environment[9] = -1500
			environment[11] = -650
		if(SOUND_ENVIRONMENT_CARPETED_HALLWAY)
			environment[1] = 14
			environment[2] = 0.76
			environment[3] = -2800
			environment[4] = -3600
			environment[6] = 0.42
			environment[9] = -4000
			environment[11] = -4800
		if(SOUND_ENVIRONMENT_HALLWAY)
			environment[1] = 22
			environment[6] = 1.55
			environment[9] = -1900
			environment[11] = -1100
			environment[13] = 0.13
			environment[14] = 0.12
		if(SOUND_ENVIRONMENT_STONE_CORRIDOR)
			environment[1] = 28
			environment[2] = 0.78
			environment[6] = 2.35
			environment[7] = 0.68
			environment[9] = -1450
			environment[11] = -700
			environment[13] = 0.18
			environment[14] = 0.28 // modest flutter-echo character from parallel hard boundaries
		if(SOUND_ENVIRONMENT_ALLEY)
			environment[1] = 24
			environment[6] = 1.05
			environment[9] = -2400
			environment[11] = -1900
			environment[13] = 0.11
			environment[14] = 0.08
		if(SOUND_ENVIRONMENT_FOREST)
			environment[1] = 45
			environment[2] = 0.42
			environment[3] = -5200
			environment[4] = -6200
			environment[6] = 0.32
			environment[9] = -6000
			environment[11] = -6500
		if(SOUND_ENVIRONMENT_CITY)
			environment[1] = 32
			environment[6] = 0.72
			environment[9] = -3000
			environment[11] = -2800
		if(SOUND_ENVIRONMENT_MOUNTAINS)
			environment[1] = 60
			environment[2] = 0.48
			environment[6] = 0.55
			environment[9] = -4200
			environment[11] = -4300
		if(SOUND_ENVIRONMENT_QUARRY)
			environment[1] = 58
			environment[6] = 3.8
			environment[7] = 0.72
			environment[9] = -1250
			environment[11] = -450
			environment[13] = 0.17
			environment[14] = 0.2
		if(SOUND_ENVIRONMENT_PLAIN, SOUND_ENVIRONMENT_PARKING_LOT)
			environment[1] = 34
			environment[2] = 0.45
			environment[3] = -5000
			environment[4] = -5500
			environment[6] = 0.28
			environment[9] = -5500
			environment[11] = -6000
		if(SOUND_ENVIRONMENT_SEWER_PIPE)
			environment[1] = 36
			environment[6] = 2.8
			environment[7] = 0.64
			environment[9] = -1300
			environment[11] = -650
			environment[13] = 0.2
			environment[14] = 0.32
		if(SOUND_ENVIRONMENT_UNDERWATER)
			environment[1] = 18
			environment[2] = 0.88
			environment[3] = -1700
			environment[4] = -5200
			environment[6] = 1.1
			environment[7] = 0.35
			environment[9] = -2400
			environment[11] = -1200
	return environment

/// Resolves one stable reverb environment for the listener's physical room and its directly
/// connected portal neighbors. BYOND's sound.environment changes the listener's environment
/// for all 3D sounds, so it must not vary per source event. Neighboring open rooms contribute
/// up to 40% of the listener mix; closed doors contribute only in proportion to leakage.
/datum/acoustic_system/proc/get_listener_room_environment(turf/listener_turf, datum/acoustic_room_profile/listener_profile, list/mix_diagnostics)
	if(!listener_turf || !listener_profile)
		return
	var/list/base_environment = listener_profile.custom_sound_environment ? listener_profile.custom_sound_environment : get_custom_room_environment(listener_profile.sound_environment)
	if(!islist(base_environment) || length(base_environment) != 23)
		return
	var/datum/acoustic_compartment/listener_compartment = compartment_by_turf[listener_turf]
	if(!listener_compartment)
		// Room profiles can be resolved before physical topology is cached (for example,
		// immediately after map generation or invalidation). The local room response is
		// still valid; lack of a compartment must not disable reverb.
		if(mix_diagnostics)
			while(length(mix_diagnostics) < 2)
				mix_diagnostics += 0
			mix_diagnostics[1] = 0
			mix_diagnostics[2] = 0
		return base_environment.Copy()
	if(!listener_compartment.portals_discovered)
		// Discover portals touching this compartment once. This is topology-time work,
		// not a scan of the map on every sound event.
		for(var/turf/compartment_turf as anything in listener_compartment.turfs)
			for(var/direction in list(NORTH, EAST, SOUTH, WEST))
				var/turf/adjacent_turf = get_step(compartment_turf, direction)
				if(!adjacent_turf)
					continue
				var/is_portal_boundary = adjacent_turf.acoustic_portal_boundary
				if(!is_portal_boundary)
					for(var/atom/movable/adjacent_object as anything in adjacent_turf)
						if(get_host_adapter().is_door(adjacent_object))
							is_portal_boundary = TRUE
							break
				if(is_portal_boundary)
					get_or_create_acoustic_portal(adjacent_turf)
	listener_compartment.portals_discovered = TRUE
	if(!length(listener_compartment.portals))
		if(mix_diagnostics)
			while(length(mix_diagnostics) < 2)
				mix_diagnostics += 0
			mix_diagnostics[1] = 0
			mix_diagnostics[2] = 0
		return base_environment.Copy()
	var/list/neighbor_environments = list()
	var/list/neighbor_weights = list()
	var/total_neighbor_weight = 0
	var/total_neighbor_count = 0
	for(var/datum/acoustic_portal/portal as anything in listener_compartment.portals)
		if(!portal || !portal.portal_turf || !islist(portal.transmission) || length(portal.transmission) < 3)
			continue
		var/list/footprint = portal.portal_footprint
		if(!islist(footprint) || !length(footprint))
			footprint = get_acoustic_portal_footprint(portal.portal_turf)
		if(!length(footprint))
			continue

		// Portal transmission is the practical aperture/open-state term: a fully open
		// portal contributes strongly, while a closed leaf contributes only its residual
		// transmitted energy. Keep frequency bands combined for room-character mixing.
		var/portal_openness
		if(portal.state == "open" || portal.state == "destroyed_opening")
			portal_openness = clamp((portal.transmission[1] + portal.transmission[2] + portal.transmission[3]) / 3, 0, 1)
		else
			// Closed doors leak some sound, but should not import a large fraction of
			// the neighboring room's reverberation.
			portal_openness = clamp(((portal.transmission[1] + portal.transmission[2] + portal.transmission[3]) / 3) * 0.18, 0, 0.10)
		if(portal_openness < 0.01)
			continue

		var/nearest_portal_distance = INFINITY
		for(var/turf/footprint_turf as anything in footprint)
			var/portal_distance = get_dist_euclidean(listener_turf, footprint_turf)
			if(portal_distance < nearest_portal_distance)
				nearest_portal_distance = portal_distance

		// Influence radius scales gently with room footprint and is bounded so that
		// enormous hangars do not let a distant doorway dominate the entire room.
		var/influence_radius = clamp(sqrt(max(listener_compartment.room_size, 1)) * 0.75, 2, 8)
		var/proximity_factor = clamp(1 - (max(nearest_portal_distance - 1, 0) / max(influence_radius - 1, 1)), 0, 1)
		if(proximity_factor <= 0)
			continue

		for(var/datum/acoustic_compartment/neighbor_compartment as anything in portal.connected_compartments)
			if(!neighbor_compartment || neighbor_compartment == listener_compartment || !length(neighbor_compartment.turfs))
				continue
			var/turf/neighbor_turf
			for(var/turf/portal_edge_turf as anything in footprint)
				for(var/direction in list(NORTH, EAST, SOUTH, WEST))
					var/turf/portal_neighbor = get_step(portal_edge_turf, direction)
					if(portal_neighbor && compartment_by_turf[portal_neighbor] == neighbor_compartment)
						neighbor_turf = portal_neighbor
						break
				if(neighbor_turf)
					break
			if(!neighbor_turf)
				continue
			var/datum/acoustic_room_profile/neighbor_profile = get_room_profile(neighbor_turf)
			if(!neighbor_profile || neighbor_profile == listener_profile)
				continue
			var/list/neighbor_environment = neighbor_profile.custom_sound_environment ? neighbor_profile.custom_sound_environment : get_custom_room_environment(neighbor_profile.sound_environment)
			if(!islist(neighbor_environment) || length(neighbor_environment) != 23)
				continue

			// A nearby listener receives up to 40% of the adjacent room's character.
			// Both doorway transmission and listener proximity reduce that contribution.
			var/neighbor_weight = clamp(0.40 * portal_openness * proximity_factor, 0, 0.40)
			if(neighbor_weight < 0.005)
				continue
			neighbor_environments += list(neighbor_environment)
			neighbor_weights += neighbor_weight
			total_neighbor_weight += neighbor_weight
			total_neighbor_count++
	if(!length(neighbor_environments))
		if(mix_diagnostics)
			if(length(mix_diagnostics))
				mix_diagnostics[1] = 0
			else
				mix_diagnostics += 0
			if(length(mix_diagnostics) >= 2)
				mix_diagnostics[2] = 0
			else
				mix_diagnostics += 0
		return

	// Cap the total contribution across multiple open portals.
	if(total_neighbor_weight > 0.4)
		var/weight_scale = 0.4 / total_neighbor_weight
		for(var/weight_index in 1 to length(neighbor_weights))
			neighbor_weights[weight_index] *= weight_scale
		total_neighbor_weight = 0.4
	var/listener_weight = 1 - total_neighbor_weight
	var/list/blended_environment = list()
	var/list/neighbor_values
	for(var/parameter_index in 1 to 23)
		if(parameter_index == 23)
			blended_environment += 63
		else if(parameter_index == 3 || parameter_index == 4 || parameter_index == 5 || parameter_index == 9 || parameter_index == 11)
			// EAX decay/room-level fields are logarithmic (milliBel); mix in linear power.
			// DM log(base, value) is required here: one-argument log() is natural log.
			var/mixed_power = (10 ** (base_environment[parameter_index] / 2000)) * listener_weight
			for(var/neighbor_index in 1 to length(neighbor_environments))
				neighbor_values = neighbor_environments[neighbor_index]
				mixed_power += (10 ** (neighbor_values[parameter_index] / 2000)) * neighbor_weights[neighbor_index]
			blended_environment += clamp(log(10, max(mixed_power, 0.0000000001)) * 2000, -10000, 2000)
		else
			var/mixed_value = base_environment[parameter_index] * listener_weight
			for(var/neighbor_index in 1 to length(neighbor_environments))
				neighbor_values = neighbor_environments[neighbor_index]
				mixed_value += neighbor_values[parameter_index] * neighbor_weights[neighbor_index]
			blended_environment += mixed_value

	if(mix_diagnostics)
		if(length(mix_diagnostics))
			mix_diagnostics[1] = total_neighbor_weight
		else
			mix_diagnostics += total_neighbor_weight
		if(length(mix_diagnostics) >= 2)
			mix_diagnostics[2] = total_neighbor_count
		else
			mix_diagnostics += total_neighbor_count
	return blended_environment

/// Smooths a listener's applied 23-field response between playback events.
/// world.time is measured in deciseconds. Room-level fields are milliBel and are
/// interpolated in linear power; the EAX flags field is switched only at completion.
/datum/acoustic_system/proc/get_smoothed_listener_environment(client/listener_client, list/target_environment, list/transition_diagnostics)
	if(!islist(target_environment) || length(target_environment) != 23)
		return
	if(!listener_client)
		return target_environment.Copy()

	var/list/state = listener_client.acoustic_reverb_transition_state
	if(!islist(state) || !islist(state["start_environment"]) || !islist(state["target_environment"]))
		listener_client.acoustic_reverb_transition_state = list(
			"start_environment" = target_environment.Copy(),
			"target_environment" = target_environment.Copy(),
			"start_time" = world.time,
			"duration" = 0,
		)
		if(transition_diagnostics)
			while(length(transition_diagnostics) < 4)
				transition_diagnostics += 0
			transition_diagnostics[3] = 1
			transition_diagnostics[4] = 0
		return target_environment.Copy()

	var/list/start_environment = state["start_environment"]
	var/list/previous_target = state["target_environment"]
	var/transition_duration = state["duration"]
	var/transition_start_time = state["start_time"]
	var/target_changed = FALSE
	for(var/parameter_index in 1 to 23)
		// Portal proximity changes continuously as the listener walks. Ignore tiny
		// per-step response drift so frequent footsteps do not restart the transition
		// before it can settle. Thresholds are expressed in each field's native units.
		var/change_threshold = 0.01
		if(parameter_index == 1)
			change_threshold = 0.5 // EnvSize, metres.
		else if(parameter_index == 3 || parameter_index == 4 || parameter_index == 5 || parameter_index == 9 || parameter_index == 11)
			change_threshold = 25 // milliBel.
		else if(parameter_index == 6)
			change_threshold = 0.05 // DecayTime, seconds.
		else if(parameter_index == 23)
			change_threshold = 0 // Flags are discrete.
		if(abs(target_environment[parameter_index] - previous_target[parameter_index]) > change_threshold)
			target_changed = TRUE
			break

	// If the target changed, first evaluate the in-flight response. Use that exact
	// response as the new start so rapid portal updates cannot restart from stale data.
	var/list/current_environment = list()
	var/current_alpha = transition_duration > 0 ? clamp((world.time - transition_start_time) / transition_duration, 0, 1) : 1
	for(var/parameter_index in 1 to 23)
		var/start_value = start_environment[parameter_index]
		var/previous_target_value = previous_target[parameter_index]
		if(parameter_index == 23)
			current_environment += current_alpha >= 1 ? previous_target_value : start_value
		else if(parameter_index == 3 || parameter_index == 4 || parameter_index == 5 || parameter_index == 9 || parameter_index == 11)
			var/start_power = 10 ** (start_value / 2000)
			var/target_power = 10 ** (previous_target_value / 2000)
			var/current_power = start_power + ((target_power - start_power) * current_alpha)
			// Convert linear power back to milliBel using base-10 logarithm.
			current_environment += clamp(log(10, max(current_power, 0.0000000001)) * 2000, -10000, 2000)
		else
			current_environment += start_value + ((previous_target_value - start_value) * current_alpha)

	if(target_changed)
		var/decay_delta = abs(target_environment[6] - current_environment[6])
		var/size_delta = abs(target_environment[1] - current_environment[1])
		transition_duration = (decay_delta >= 0.75 || size_delta >= 15) ? 12 : 7
		transition_start_time = world.time
		start_environment = current_environment.Copy()
		previous_target = target_environment.Copy()
		state["start_environment"] = start_environment
		state["target_environment"] = previous_target
		state["start_time"] = transition_start_time
		state["duration"] = transition_duration

	var/elapsed = max(world.time - transition_start_time, 0)
	var/transition_alpha = transition_duration > 0 ? clamp(elapsed / transition_duration, 0, 1) : 1
	var/list/smoothed_environment = list()
	for(var/parameter_index in 1 to 23)
		var/current_value = start_environment[parameter_index]
		var/target_value = previous_target[parameter_index]
		if(parameter_index == 23)
			smoothed_environment += transition_alpha >= 1 ? target_value : current_value
		else if(parameter_index == 3 || parameter_index == 4 || parameter_index == 5 || parameter_index == 9 || parameter_index == 11)
			var/start_power = 10 ** (current_value / 2000)
			var/target_power = 10 ** (target_value / 2000)
			var/mixed_power = start_power + ((target_power - start_power) * transition_alpha)
			// Convert linear power back to milliBel using base-10 logarithm.
			smoothed_environment += clamp(log(10, max(mixed_power, 0.0000000001)) * 2000, -10000, 2000)
		else
			smoothed_environment += current_value + ((target_value - current_value) * transition_alpha)
	if(transition_diagnostics)
		while(length(transition_diagnostics) < 4)
			transition_diagnostics += 0
		transition_diagnostics[3] = transition_alpha
		transition_diagnostics[4] = transition_duration / 10
	return smoothed_environment

/datum/acoustic_system/proc/clear_listener_reverb_cache_for_portal(datum/acoustic_portal/portal)
	if(!portal || !portal.connected_compartments)
		return
	for(var/datum/acoustic_compartment/connected_compartment as anything in portal.connected_compartments)
		if(connected_compartment && connected_compartment.listener_reverb_environment_cache)
			connected_compartment.listener_reverb_environment_cache.Cut()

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
	var/datum/acoustic_room_profile/source_room
	var/atom/movable/source_door
	for(var/atom/movable/source_object as anything in source_turf)
		if(get_host_adapter().is_door(source_object))
			source_door = source_object
			break
	if(source_door || source_turf.acoustic_portal_boundary)
		source_room = get_portal_endpoint_profile_for_listener(source_turf, listener_turf)
	source_room ||= get_room_profile(source_turf)
	var/datum/acoustic_room_profile/listener_room = get_room_profile(listener_turf)
	var/source_room_gain = source_room ? source_room.room_level_gain : 1
	var/listener_room_gain = listener_room ? listener_room.room_level_gain : 1
	// Reverb/reflection is a decay/character property, not a free loudness multiplier.
	// Keep room level compensation narrow so highly reflective rooms do not make every
	// transient disproportionately louder than equally authored events.
	var/mean_room_gain = clamp((source_room_gain + listener_room_gain) / 2, 0.95, 1.05)
	received_gain = max(received_gain, event_profile.transmission_gain_floor)
	return clamp(received_gain * mean_room_gain, 0, 1.10)

/// Material-specific transmission for transparent structural barriers. Windows remain blockers,
/// but glass/reinforcement attenuate high frequencies differently from opaque construction.
/datum/acoustic_system/proc/get_acoustic_blocker_transmission(atom/movable/blocker)
	if(!blocker)
		return
	// Windows are directional boundaries and are evaluated by route edge, not as
	// whole-turf blockers. Fulltile windows are handled by the same edge resolver.
	if(get_host_adapter().is_window(blocker))
		return
	if(blocker.acoustic_transmission)
		return blocker.acoustic_transmission
	if(blocker.density && get_host_adapter().is_structure_or_machinery(blocker))
		return list(0.72, 0.46, 0.22)
	return

/datum/acoustic_system/proc/get_window_edge_transmission(turf/from_turf, turf/to_turf)
	if(!from_turf || !to_turf)
		return list(1, 1, 1)
	var/direction = get_dir(from_turf, to_turf)
	var/list/source_cache = window_edge_cache_by_turf[from_turf]
	if(!source_cache)
		source_cache = list()
		window_edge_cache_by_turf[from_turf] = source_cache
	var/cache_key = "[direction]"
	var/list/cached = source_cache[cache_key]
	if(cached)
		return cached
	var/list/result = list(1, 1, 1)
	if(direction == NORTHEAST || direction == SOUTHEAST || direction == SOUTHWEST || direction == NORTHWEST)
		// A diagonal route can pass around a directional pane by either cardinal
		// corner. Use the better of those two physical crossings rather than letting
		// diagonal graph edges bypass every window.
		var/cardinal_a = (direction == NORTHEAST || direction == NORTHWEST) ? NORTH : SOUTH
		var/cardinal_b = (direction == NORTHEAST || direction == SOUTHEAST) ? EAST : WEST
		var/turf/corner_a = get_step(from_turf, cardinal_a)
		var/turf/corner_b = get_step(from_turf, cardinal_b)
		var/list/path_a_first = get_window_edge_transmission(from_turf, corner_a)
		var/list/path_a_second = get_window_edge_transmission(corner_a, to_turf)
		var/list/path_b_first = get_window_edge_transmission(from_turf, corner_b)
		var/list/path_b_second = get_window_edge_transmission(corner_b, to_turf)
		for(var/band in 1 to 3)
			var/path_a_gain = path_a_first[band] * path_a_second[band]
			var/path_b_gain = path_b_first[band] * path_b_second[band]
			result[band] = max(path_a_gain, path_b_gain)
		source_cache[cache_key] = result
		return result
	var/reverse_direction = REVERSE_DIR(direction)
	for(var/atom/movable/candidate as anything in from_turf)
		if(!get_host_adapter().window_blocks_edge(candidate, direction))
			continue
		var/list/window_transmission = get_host_adapter().get_window_transmission(candidate)
		for(var/band in 1 to 3)
			result[band] *= window_transmission[band]
	for(var/atom/movable/candidate as anything in to_turf)
		if(!get_host_adapter().window_blocks_edge(candidate, reverse_direction))
			continue
		var/list/window_transmission = get_host_adapter().get_window_transmission(candidate)
		for(var/band in 1 to 3)
			result[band] *= window_transmission[band]
	source_cache[cache_key] = result
	return result

/// Combines destination-turf attenuation with window attenuation on the crossed edge.
/datum/acoustic_system/proc/get_route_edge_transmission(turf/from_turf, turf/to_turf)
	var/list/turf_transmission = get_boundary_transmission(to_turf)
	if(!islist(turf_transmission) || length(turf_transmission) < 3)
		turf_transmission = list(1, 1, 1)
	var/list/window_transmission = get_window_edge_transmission(from_turf, to_turf)
	if(!islist(window_transmission) || length(window_transmission) < 3)
		window_transmission = list(1, 1, 1)
	return list(turf_transmission[1] * window_transmission[1], turf_transmission[2] * window_transmission[2], turf_transmission[3] * window_transmission[3])

/datum/acoustic_system/proc/get_boundary_transmission(turf/boundary_turf)
	if(!boundary_turf)
		return list(1, 1, 1)
	var/list/cached = boundary_cache[boundary_turf]
	if(cached)
		return cached

	// Resolve a door/filler tile before applying ordinary turf attenuation. A multi-tile
	// airlock footprint is one portal: its dense machinery/filler must not also receive
	// the generic opaque-wall coefficient. The portal datum already owns the door state
	// and the footprint's fixed-obstruction estimate.
	var/turf/portal_anchor_turf = get_acoustic_portal_anchor_turf(boundary_turf)
	var/datum/acoustic_portal/portal = portal_by_turf[portal_anchor_turf]
	if(!portal && (boundary_turf.acoustic_portal_boundary || get_acoustic_door_on_turf(boundary_turf)))
		portal = get_or_create_acoustic_portal(boundary_turf)

	var/list/result = list(1, 1, 1)
	if(boundary_turf.acoustic_transmission)
		result = boundary_turf.acoustic_transmission.Copy()
	else if(!portal && (boundary_turf.density || boundary_turf.opacity))
		// Only ordinary structural turf receives the opaque-wall coefficient. Portal
		// tiles are evaluated by their owning portal below, not as a second wall.
		result = list(0.46, 0.24, 0.08)

	// Room material transmission belongs to ordinary room boundaries. A portal's
	// transmission is authoritative for its complete footprint; multiplying the
	// adjacent room profile here made the same doorway behave differently depending
	// on which of its two tiles the propagation route crossed.
	if(!portal)
		var/datum/acoustic_room_profile/room_profile = get_room_profile(boundary_turf)
		if(room_profile)
			result[1] *= room_profile.low_band_transmission
			result[2] *= room_profile.mid_band_transmission
			result[3] *= room_profile.high_band_transmission

	// Non-portal boundaries retain the normal per-object attenuation. For portal
	// footprints, fixed blockers were already included in the portal's obstruction
	// estimate, so do not count the door/filler or those same blockers a second time.
	if(!portal)
		for(var/atom/movable/blocker as anything in boundary_turf)
			if(!blocker.density || get_host_adapter().is_window(blocker))
				continue
			var/list/blocker_transmission = get_acoustic_blocker_transmission(blocker)
			if(!blocker_transmission)
				continue
			for(var/band in 1 to 3)
				result[band] *= clamp(blocker_transmission[band] || 0, 0, 1)
	else if(portal.transmission)
		for(var/band in 1 to 3)
			result[band] *= clamp(portal.transmission[band] || 0, 0, 1)

	// Authored absorption is a per-tile surface loss, not a portal/door modifier.
	// It is expressed as absorption coefficients (0..1), then converted to transmission.
	if(!portal)
		var/list/authored_absorption = get_turf_acoustic_absorption(boundary_turf)
		if(islist(authored_absorption) && length(authored_absorption) == 3)
			for(var/band in 1 to 3)
				result[band] *= (1 - authored_absorption[band])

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
	var/list/source_absorption = get_turf_acoustic_absorption(source_turf)
	if(islist(source_absorption) && length(source_absorption) >= 3)
		for(var/band in 1 to 3)
			transmission[band] *= (1 - source_absorption[band])
	var/turf/current = source_turf
	var/step_limit = get_dist(source_turf, listener_turf) + 1
	var/step_count = 0
	while(current != listener_turf && step_count < step_limit)
		var/direction = get_dir(current, listener_turf)
		var/turf/next_turf = get_step(current, direction)
		if(!next_turf || next_turf == current)
			return
		var/list/edge = get_route_edge_transmission(current, next_turf)
		if(!islist(edge) || length(edge) < 3)
			edge = list(1, 1, 1)
		for(var/band in 1 to 3)
			transmission[band] *= edge[band]
		if(direction == NORTHEAST || direction == SOUTHEAST || direction == SOUTHWEST || direction == NORTHWEST)
			var/cardinal_a = (direction == NORTHEAST || direction == NORTHWEST) ? NORTH : SOUTH
			var/cardinal_b = (direction == NORTHEAST || direction == SOUTHEAST) ? EAST : WEST
			var/list/corner_a = get_boundary_transmission(get_step(current, cardinal_a))
			var/list/corner_b = get_boundary_transmission(get_step(current, cardinal_b))
			if(!islist(corner_a) || length(corner_a) < 3)
				corner_a = list(1, 1, 1)
			if(!islist(corner_b) || length(corner_b) < 3)
				corner_b = list(1, 1, 1)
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
	var/list/source_absorption = get_turf_acoustic_absorption(source_turf)
	if(islist(source_absorption) && length(source_absorption) >= 3)
		low_start_transmission *= (1 - source_absorption[1])
		mid_start_transmission *= (1 - source_absorption[2])
		high_start_transmission *= (1 - source_absorption[3])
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
					next_edge_transmission = get_route_edge_transmission(current, next_turf)
				if(EAST)
					next_turf = east_turf
					next_edge_transmission = get_route_edge_transmission(current, next_turf)
				if(SOUTH)
					next_turf = south_turf
					next_edge_transmission = get_route_edge_transmission(current, next_turf)
				if(WEST)
					next_turf = west_turf
					next_edge_transmission = get_route_edge_transmission(current, next_turf)
				if(NORTHEAST)
					next_turf = get_step(current, NORTHEAST)
					next_edge_transmission = next_turf ? get_route_edge_transmission(current, next_turf) : null
					diagonal_crossed_a_transmission = north_transmission
					diagonal_crossed_b_transmission = east_transmission
					is_diagonal = TRUE
				if(SOUTHEAST)
					next_turf = get_step(current, SOUTHEAST)
					next_edge_transmission = next_turf ? get_route_edge_transmission(current, next_turf) : null
					diagonal_crossed_a_transmission = south_transmission
					diagonal_crossed_b_transmission = east_transmission
					is_diagonal = TRUE
				if(SOUTHWEST)
					next_turf = get_step(current, SOUTHWEST)
					next_edge_transmission = next_turf ? get_route_edge_transmission(current, next_turf) : null
					diagonal_crossed_a_transmission = south_transmission
					diagonal_crossed_b_transmission = west_transmission
					is_diagonal = TRUE
				if(NORTHWEST)
					next_turf = get_step(current, NORTHWEST)
					next_edge_transmission = next_turf ? get_route_edge_transmission(current, next_turf) : null
					diagonal_crossed_a_transmission = north_transmission
					diagonal_crossed_b_transmission = west_transmission
					is_diagonal = TRUE
			if(!next_turf)
				continue
			relax_transmission_edge(current, next_turf, is_diagonal ? 1.414 : 1, next_edge_transmission, diagonal_crossed_a_transmission, diagonal_crossed_b_transmission, max_distance, steps_by_turf, transmission_by_turf, previous_turf_by_turf, frontier, settled_turfs, low_weight, mid_weight, high_weight)
		var/turf/above_turf = get_host_adapter().get_turf_above(current)
		var/turf/below_turf = get_host_adapter().get_turf_below(current)
		if(above_turf && (get_host_adapter().has_vertical_acoustic_link(current) || get_host_adapter().has_vertical_acoustic_link(above_turf) || get_host_adapter().is_transparent_turf(current) || get_host_adapter().is_transparent_turf(above_turf)))
			var/list/above_transmission = get_boundary_transmission(above_turf)
			relax_transmission_edge(current, above_turf, 5, above_transmission, null, null, max_distance, steps_by_turf, transmission_by_turf, previous_turf_by_turf, frontier, settled_turfs, low_weight, mid_weight, high_weight)
		if(below_turf && (get_host_adapter().has_vertical_acoustic_link(current) || get_host_adapter().has_vertical_acoustic_link(below_turf) || get_host_adapter().is_transparent_turf(current) || get_host_adapter().is_transparent_turf(below_turf)))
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
	invalidate_acoustic_portals_near(portal_turf)
	transmission_cache_by_source.Cut()
	transmission_cache_order.Cut()
	direct_transmission_cache_by_source.Cut()
	direct_transmission_cache_entries = 0
	transmission_cache_entries = 0
	var/list/changed_footprint = get_acoustic_portal_footprint(portal_turf)
	for(var/turf/footprint_turf as anything in changed_footprint)
		boundary_cache -= footprint_turf
		window_edge_cache_by_turf -= footprint_turf
		for(var/direction in list(NORTH, EAST, SOUTH, WEST))
			var/turf/adjacent = get_step(footprint_turf, direction)
			if(adjacent)
				window_edge_cache_by_turf -= adjacent

/// Drops cached boundary data around a changed tile so newly built/opened barriers take effect.
/datum/acoustic_system/proc/invalidate_turf(turf/changed_turf, preserve_portal_boundary = TRUE)
	if(!changed_turf)
		return
	listener_topology_generation++
	invalidate_acoustic_portals_near(changed_turf)
	if(!preserve_portal_boundary)
		changed_turf.acoustic_portal_boundary = FALSE
	// A door/wall change can alter every route captured in this tick's snapshots.
	transmission_cache_by_source.Cut()
	transmission_cache_order.Cut()
	direct_transmission_cache_by_source.Cut()
	direct_transmission_cache_entries = 0
	transmission_cache_entries = 0
	boundary_cache -= changed_turf
	acoustic_absorption_cache -= changed_turf
	window_edge_cache_by_turf -= changed_turf
	reflection_gain_cache -= changed_turf
	invalidate_room_profile(changed_turf)
	for(var/direction in list(NORTH, EAST, SOUTH, WEST))
		var/turf/adjacent = get_step(changed_turf, direction)
		if(adjacent)
			boundary_cache -= adjacent
			window_edge_cache_by_turf -= adjacent
			reflection_gain_cache -= adjacent
			invalidate_room_profile(adjacent)
	var/turf/above_turf = get_host_adapter().get_turf_above(changed_turf)
	var/turf/below_turf = get_host_adapter().get_turf_below(changed_turf)
	if(above_turf)
		boundary_cache -= above_turf
		window_edge_cache_by_turf -= above_turf
		reflection_gain_cache -= above_turf
		invalidate_room_profile(above_turf)
	if(below_turf)
		boundary_cache -= below_turf
		window_edge_cache_by_turf -= below_turf
		reflection_gain_cache -= below_turf
		invalidate_room_profile(below_turf)

/// Invalidates acoustic mapping and geometry caches for every turf in an authored area.
/// This is a map-edit/configuration path, not a sound-playback path.
/datum/acoustic_system/proc/invalidate_area(area/changed_area)
	if(!changed_area)
		return
	for(var/turf/area_turf as anything in changed_area)
		invalidate_turf(area_turf)

/// Validates an authored absorption value: one scalar or three low/mid/high coefficients.
/datum/acoustic_system/proc/is_valid_acoustic_absorption(value)
	if(isnum(value))
		return value >= 0 && value <= 1
	if(!islist(value) || length(value) != 3)
		return FALSE
	for(var/band in 1 to 3)
		if(!isnum(value[band]) || value[band] < 0 || value[band] > 1)
			return FALSE
	return TRUE

/// Invalidates every portal that references a compartment before that compartment is destroyed.
/// This is mutation-time work; it is deliberately absent from the gunfire propagation path.
/datum/acoustic_system/proc/invalidate_compartment_portals(datum/acoustic_compartment/compartment)
	if(!compartment || !length(compartment.portals))
		return
	var/list/attached_portals = compartment.portals.Copy()
	for(var/datum/acoustic_portal/portal as anything in attached_portals)
		if(!portal)
			continue
		clear_listener_reverb_cache_for_portal(portal)
		for(var/datum/acoustic_compartment/connected_compartment as anything in portal.connected_compartments)
			if(connected_compartment && connected_compartment != compartment)
				connected_compartment.portals_discovered = FALSE
		if(portal.portal_turf)
			portal_by_turf -= portal.portal_turf
		qdel(portal)
	compartment.portals.Cut()

/// Invalidates the complete cached compartment because a single wall change can split or join it.
/datum/acoustic_system/proc/invalidate_room_profile(turf/room_turf)
	if(!room_turf)
		return
	var/datum/acoustic_compartment/compartment = compartment_by_turf[room_turf]
	if(!compartment)
		room_profile_by_turf -= room_turf
		room_turf.auto_acoustic_sound_environment = SOUND_ENVIRONMENT_NONE
		return
	invalidate_compartment_portals(compartment)
	var/list/retired_zones = acoustic_zones_by_compartment[compartment]
	if(retired_zones)
		for(var/datum/acoustic_zone/retired_zone as anything in retired_zones)
			for(var/turf/zone_turf as anything in retired_zone.turfs)
				acoustic_zone_by_turf -= zone_turf
			qdel(retired_zone)
		acoustic_zones_by_compartment -= compartment
	for(var/turf/assigned_turf as anything in compartment.turfs)
		room_profile_by_turf -= assigned_turf
		compartment_by_turf -= assigned_turf
		assigned_turf.auto_acoustic_sound_environment = SOUND_ENVIRONMENT_NONE
	qdel(compartment)

/datum/acoustic_system/proc/on_boundary_moved(atom/movable/source, atom/old_loc)
	SIGNAL_HANDLER
	// This is the existing COMSIG_MOVABLE_MOVED handler. Reuse it for listener
	// invalidation rather than registering a second callback for the same signal.
	// RegisterSignal supports one handler per signal/target unless explicitly overridden;
	// overriding here would silently remove boundary topology invalidation.
	if(ismob(source))
		var/mob/moved_mob = source
		if(moved_mob.client)
			listener_discovery_generation++
		// Mob density is a movement/collision property, not a static acoustic
		// boundary. Do not invalidate room topology when a player or NPC walks.
		// The listener generation above is sufficient to invalidate negative
		// listener-discovery results after a client moves.
		return
	var/turf/old_turf = get_turf(old_loc)
	var/turf/new_turf = get_turf(source)
	var/is_door = get_host_adapter().is_door(source)
	if(is_door)
		// The vacated doorway remains a portal boundary. Its neighboring compartments
		// were already separated while the door occupied this turf, so preserve their
		// cached identities and invalidate only portal/route state. The destination is
		// different: inserting a door there can split an existing compartment, so it
		// still requires full room-topology invalidation.
		if(old_turf)
			old_turf.acoustic_portal_boundary = TRUE
			GLOB.acoustic_system.invalidate_portal_state(old_turf)
		if(new_turf)
			GLOB.acoustic_system.invalidate_turf(new_turf)
		return
	GLOB.acoustic_system.invalidate_turf(old_turf)
	GLOB.acoustic_system.invalidate_turf(new_turf)

/datum/acoustic_system/proc/on_boundary_opacity_changed(atom/source, new_opacity)
	SIGNAL_HANDLER
	var/turf/changed_turf = get_turf(source)
	if(get_host_adapter().is_door(source))
		// Door opacity is a portal state, not a room-wall topology change. The
		// doorway turf is excluded from room designation whether open or closed.
		GLOB.acoustic_system.invalidate_portal_state(changed_turf)
		return
	GLOB.acoustic_system.invalidate_turf(changed_turf)

/datum/acoustic_system/proc/on_boundary_density_changed(atom/source)
	SIGNAL_HANDLER
	var/turf/changed_turf = get_turf(source)
	if(get_host_adapter().is_door(source))
		if(get_host_adapter().door_state_changes_room_topology(source))
			// Firedoors are not permanent doorway boundaries: open means a continuous
			// room region; closed means a sealed portal separating two compartments.
			// Rebuild local compartment membership on both transitions.
			GLOB.acoustic_system.invalidate_turf(changed_turf, preserve_portal_boundary = FALSE)
			return
		// Ordinary doors preserve adjacent room identities while only portal
		// transmission changes with their open/closed state.
		GLOB.acoustic_system.invalidate_portal_state(changed_turf)
		return
	GLOB.acoustic_system.invalidate_turf(changed_turf)

/datum/acoustic_system/proc/on_boundary_anchored_changed(atom/source, new_anchored)
	SIGNAL_HANDLER
	var/turf/changed_turf = get_turf(source)
	if(get_host_adapter().is_door(source))
		GLOB.acoustic_system.invalidate_portal_state(changed_turf)
		return
	GLOB.acoustic_system.invalidate_turf(changed_turf)

/datum/acoustic_system/proc/on_boundary_dir_changed(atom/source, old_dir, new_dir)
	SIGNAL_HANDLER
	var/turf/changed_turf = get_turf(source)
	if(get_host_adapter().is_door(source))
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
	GLOB.acoustic_system?.invalidate_turf(src)

/turf/proc/set_acoustic_material(material)
	if(!isnull(material) && !(material in list("grass", "carpet", "wood", "concrete", "stone", "metal", "other")))
		CRASH("Invalid acoustic material [material]")
	acoustic_material = material
	GLOB.acoustic_system?.invalidate_turf(src)

/turf/proc/set_acoustic_absorption(absorption)
	if(!isnull(absorption) && !GLOB.acoustic_system.is_valid_acoustic_absorption(absorption))
		CRASH("Invalid acoustic absorption; expected 0..1 or list(low, mid, high)")
	if(islist(absorption))
		var/list/absorption_values = absorption
		acoustic_absorption = absorption_values.Copy()
	else
		acoustic_absorption = absorption
	GLOB.acoustic_system?.invalidate_turf(src)

/area/proc/set_acoustic_room_profile(profile_path)
	if(profile_path && !ispath(profile_path, /datum/acoustic_room_profile))
		CRASH("Invalid acoustic room profile [profile_path]")
	acoustic_room_profile = profile_path
	GLOB.acoustic_system?.invalidate_area(src)

/area/proc/set_acoustic_mode(new_mode)
	if(!(new_mode in list(ACOUSTIC_MODE_AUTO, ACOUSTIC_MODE_OVERRIDE, ACOUSTIC_MODE_HINT)))
		CRASH("Invalid acoustic mode [new_mode]")
	acoustic_mode = new_mode
	GLOB.acoustic_system?.invalidate_area(src)

/area/proc/set_acoustic_environment(new_environment)
	if(!isnum(new_environment) || (new_environment != SOUND_ENVIRONMENT_NONE && (new_environment < SOUND_ENVIRONMENT_GENERIC || new_environment > SOUND_ENVIRONMENT_UNDERWATER)))
		CRASH("Invalid acoustic environment [new_environment]")
	acoustic_environment = new_environment
	GLOB.acoustic_system?.invalidate_area(src)

/area/proc/set_acoustic_material(material)
	if(!isnull(material) && !(material in list("grass", "carpet", "wood", "concrete", "stone", "metal", "other")))
		CRASH("Invalid acoustic material [material]")
	acoustic_material = material
	GLOB.acoustic_system?.invalidate_area(src)

/area/proc/set_acoustic_absorption(absorption)
	if(!isnull(absorption) && !GLOB.acoustic_system.is_valid_acoustic_absorption(absorption))
		CRASH("Invalid acoustic absorption; expected 0..1 or list(low, mid, high)")
	if(islist(absorption))
		var/list/absorption_values = absorption
		acoustic_absorption = absorption_values.Copy()
	else
		acoustic_absorption = absorption
	GLOB.acoustic_system?.invalidate_area(src)

/// Plays a weapon impact layer from its captured firing position.
/proc/play_weapon_sound_tail(origin_x, origin_y, origin_z, soundin, volume, vary, extrarange, acoustic_profile, list/precomputed_listeners = null, playback_channel = 0)
	var/turf/origin = locate(origin_x, origin_y, origin_z)
	if(!origin || !soundin)
		return
	playsound(origin, soundin, volume, vary, extrarange, channel = playback_channel, acoustic_profile = acoustic_profile, precomputed_listeners = precomputed_listeners, use_precomputed_listeners = !isnull(precomputed_listeners))
