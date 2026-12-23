/// Observe the actual layers delivered by playsound() without needing a connected client.
/mob/acoustic_test_listener
	density = FALSE
	var/report_range
	var/tail_range
	var/tail_sample

/mob/acoustic_test_listener/playsound_local(turf/turf_source, soundin, vol, vary, frequency, falloff_exponent, channel, pressure_affected, sound/sound_to_use, max_distance, falloff_distance, distance_multiplier, use_reverb, volume_preference, min_volume, acoustic_profile)
	if(acoustic_profile == /datum/acoustic_event_profile/weapon_report)
		report_range = max_distance
	if(acoustic_profile == /datum/acoustic_event_profile/weapon_tail)
		tail_range = max_distance
		tail_sample = soundin
	return TRUE

/datum/unit_test/acoustic_gunshot/Run()
	var/obj/item/gun/ballistic/automatic/pistol/pistol = EASY_ALLOCATE()
	var/mob/acoustic_test_listener/listener = EASY_ALLOCATE()
	var/list/listeners = list(listener)
	var/turf/origin = get_turf(pistol)
	var/datum/acoustic_system/system = GLOB.acoustic_system
	var/datum/acoustic_room_profile/room = system.get_room_profile(origin)
	var/datum/acoustic_soundbank/bank = system.get_ammunition_soundbank(pistol.chambered)
	TEST_ASSERT_NOTNULL(bank, "The pistol must start with a round with an acoustic bank")
	pistol.play_fire_sound_tail(origin, FALSE, listeners)
	pistol.fire_sounds(listeners)
	TEST_ASSERT_NOTNULL(listener.tail_sample, "Expected a normal shot tail")
	TEST_ASSERT_EQUAL(listener.tail_sample, bank.room_tails[room.room_sound_tail], "Wrong room sample for normal fire")
	var/datum/acoustic_event_profile/tail_profile = system.get_event_profile(bank.tail_acoustic_profile)
	TEST_ASSERT_EQUAL(listener.tail_range, (SOUND_RANGE + bank.tail_range) * tail_profile.range_multiplier, "Normal fire should keep the bank's range")
	var/normal_report_range = listener.report_range
	var/normal_channel = pistol.acoustic_tail_channel

	pistol.suppressed = SUPPRESSED_QUIET
	listener.tail_sample = null
	listener.report_range = null
	listener.tail_range = null
	pistol.play_fire_sound_tail(origin, TRUE, listeners)
	pistol.fire_sounds(listeners)
	TEST_ASSERT_NOTNULL(listener.tail_sample, "Expected a suppressed tail at the firing position")
	TEST_ASSERT_EQUAL(listener.tail_sample, system.get_ammunition_room_tail(pistol.chambered, room, TRUE), "Wrong room sample for suppressed fire")
	TEST_ASSERT_EQUAL(pistol.acoustic_tail_channel, normal_channel, "Rapid fire should reuse the gun's tail channel")
	TEST_ASSERT(listener.report_range > 0 && listener.report_range < normal_report_range, "Suppressor should reduce the report range")
	TEST_ASSERT(listener.tail_range > 0 && listener.tail_range <= listener.report_range, "Suppressed tail reaches [listener.tail_range] tiles but the shot reaches [listener.report_range]")

	var/channel_key = num2text(normal_channel)
	var/channel_owner = SSsounds.using_channels[channel_key]
	TEST_ASSERT_NOTNULL(channel_owner, "A playing tail should own a channel")
	qdel(pistol)
	TEST_ASSERT_NULL(SSsounds.using_channels[channel_key], "Deleting the gun must release its tail")
	var/list/reservations = SSsounds.using_channels_by_datum[channel_owner]
	TEST_ASSERT(!reservations?.Find(normal_channel), "Released channels must also leave the reservation list")

/datum/unit_test/acoustic_empty_shot/Run()
	var/obj/item/gun/ballistic/automatic/pistol/pistol = EASY_ALLOCATE()
	pistol.play_fire_sound_tail(get_turf(pistol), precomputed_listeners = list())
	TEST_ASSERT_NULL(pistol.acoustic_tail_channel, "A shot without listeners should not reserve a sound channel")
	TEST_ASSERT_NULL(pistol.acoustic_tail_timer, "A shot without listeners should not start a release timer")

/datum/unit_test/acoustic_listener_movement/Run()
	var/turf/origin = run_loc_floor_bottom_left
	var/mob/acoustic_test_listener/listener = allocate(/mob/acoustic_test_listener, get_step(origin, EAST))
	listener.enable_client_mobs_in_contents()
	var/list/before = get_acoustic_sound_listener_candidates(origin, 0)
	listener.forceMove(origin)
	var/list/after = get_acoustic_sound_listener_candidates(origin, 0)
	listener.clear_important_client_contents()
	TEST_ASSERT(!length(before), "The origin should have no listeners before the move")
	TEST_ASSERT(listener in after, "An empty query must expire when a non-dense listener enters range")

/// A second shot after changing the surface must not reuse the old transmission map.
/datum/unit_test/acoustic_gunshot_absorption/Run()
	var/turf/origin = run_loc_floor_bottom_left
	var/turf/middle = get_step(origin, EAST)
	var/turf/listener = get_step(middle, EAST)
	var/datum/acoustic_system/system = GLOB.acoustic_system
	var/list/targets = list()
	targets[listener] = TRUE
	var/profile = /datum/acoustic_event_profile/weapon_report
	var/list/before = system.get_transmission_snapshot(origin, 2, profile, targets)
	var/previous_absorption = middle.acoustic_absorption
	middle.set_acoustic_absorption(list(0, 0.5, 1))
	var/list/after = system.get_transmission_snapshot(origin, 2, profile, targets)
	middle.set_acoustic_absorption(previous_absorption)
	var/list/clear_bands = before["transmission"][listener]
	var/list/filtered_bands = after["transmission"][listener]
	TEST_ASSERT_NOTNULL(clear_bands, "The shot should reach a listener two tiles away")
	TEST_ASSERT_NOTNULL(filtered_bands, "Absorption should preserve the route")
	TEST_ASSERT_EQUAL(filtered_bands[1], clear_bands[1], "Low frequencies should be unaffected")
	TEST_ASSERT_EQUAL(filtered_bands[2], clear_bands[2] / 2, "Mid frequencies should be halved")
	TEST_ASSERT_EQUAL(filtered_bands[3], 0, "High frequencies should be fully absorbed")

/// The generated-map fallback must see nested listeners before the grid catches up.
/datum/unit_test/acoustic_generated_listeners/Run()
	var/turf/origin = run_loc_floor_bottom_left
	var/obj/item/storage/box/carrier = allocate(/obj/item/storage/box, get_step(origin, EAST))
	var/mob/acoustic_test_listener/listener = allocate(/mob/acoustic_test_listener, carrier)
	listener.enable_client_mobs_in_contents()
	var/list/nearby = get_generated_map_sound_listeners(origin, 1)
	var/list/outside = get_generated_map_sound_listeners(origin, 0)
	get_acoustic_sound_listener_candidates(origin, 0)
	carrier.forceMove(origin)
	var/list/moved = get_acoustic_sound_listener_candidates(origin, 0)
	listener.clear_important_client_contents()
	TEST_ASSERT(listener in nearby, "A listener inside a carrier should be discovered")
	TEST_ASSERT(!(listener in outside), "Discovery must respect the range")
	TEST_ASSERT(listener in moved, "Moving a carrier must expire negative listener queries")

/datum/unit_test/acoustic_cache_turn/Run()
	var/mob/living/carbon/human/turner = allocate(/mob/living/carbon/human/consistent)
	var/turf/origin = get_turf(turner)
	var/datum/acoustic_system/system = GLOB.acoustic_system
	var/list/targets = list()
	targets[get_step(origin, EAST)] = TRUE
	var/list/first = system.get_transmission_snapshot(origin, 5, /datum/acoustic_event_profile/weapon_report, targets)
	var/datum/acoustic_compartment/room = system.compartment_by_turf[origin]
	turner.setDir(turn(turner.dir, 90))
	var/list/repeated = system.get_transmission_snapshot(origin, 5, /datum/acoustic_event_profile/weapon_report, targets)
	TEST_ASSERT_EQUAL(first, repeated, "Turning a mob should preserve a cached shot")
	TEST_ASSERT_EQUAL(room, system.compartment_by_turf[origin], "Turning a mob should preserve the room")
	var/list/tail = system.get_transmission_snapshot(origin, 5, /datum/acoustic_event_profile/weapon_tail, targets)
	TEST_ASSERT_NOTEQUAL(first, tail, "Reports and tails have different spectral weights")

/datum/unit_test/acoustic_window_route/Run()
	var/datum/acoustic_system/system = GLOB.acoustic_system
	var/turf/origin = run_loc_floor_bottom_left
	var/turf/diagonal = get_step(origin, NORTHEAST)
	var/list/clear = system.get_window_edge_transmission(origin, diagonal)
	var/obj/structure/window/fulltile/pane = allocate(/obj/structure/window/fulltile, diagonal)
	var/list/blocked = system.get_window_edge_transmission(origin, diagonal)
	TEST_ASSERT(blocked[3] < clear[3], "New glass should attenuate the cached diagonal")
	qdel(pane)
	var/list/reopened = system.get_window_edge_transmission(origin, diagonal)
	TEST_ASSERT_EQUAL(reopened[3], clear[3], "Removing glass must reopen both diagonal routes")
	var/obj/structure/window/directional = allocate(/obj/structure/window, origin, EAST)
	var/turf/east = get_step(origin, EAST)
	var/list/facing = system.get_window_edge_transmission(origin, east)
	directional.setDir(NORTH)
	var/list/rotated = system.get_window_edge_transmission(origin, east)
	TEST_ASSERT(rotated[3] > facing[3], "Rotating a directional pane must update its transmission")

/// Virtual floors can sit far apart in map coordinates but share a vertical edge.
/datum/unit_test/acoustic_reserved_levels/Run()
	var/datum/turf_reservation/floors = SSmapping.request_turf_block_reservation(8, 8, 2, turf_type_override = /turf/open/indestructible)
	TEST_ASSERT_NOTNULL(floors, "Unable to reserve two acoustic floors")
	var/turf/origin = floors.bottom_left_turfs[1]
	var/turf/destination = floors.bottom_left_turfs[2]
	origin.acoustic_vertical_link = TRUE
	GLOB.acoustic_system.assign_room_profiles(floors.reserved_turfs)
	var/mob/acoustic_test_listener/listener = allocate(/mob/acoustic_test_listener, destination)
	listener.enable_client_mobs_in_contents()
	var/list/offset = floors.get_acoustic_floor_offset(origin, destination)
	var/list/reverse_offset = floors.get_acoustic_floor_offset(destination, origin)
	var/list/candidates = playsound(origin, 'sound/items/weapons/gun/pistol/shot_suppressed.ogg', 50, FALSE, SILENCED_SOUND_EXTRARANGE, acoustic_profile = /datum/acoustic_event_profile/weapon_report)
	var/discovered = (listener in candidates)
	var/received = listener.report_range
	listener.clear_important_client_contents()
	qdel(listener)
	origin.acoustic_vertical_link = FALSE
	qdel(floors)
	TEST_ASSERT(discovered, "The floor below must be included in listener discovery")
	TEST_ASSERT_NOTNULL(offset, "Expected a virtual displacement from the floor above")
	TEST_ASSERT_NOTNULL(reverse_offset, "Expected a virtual displacement from the floor below")
	TEST_ASSERT_EQUAL(offset[1], 0, "The tile directly above must not pan left or right")
	TEST_ASSERT_EQUAL(offset[2], 5, "The upper floor should sound overhead")
	TEST_ASSERT_EQUAL(offset[3], 0, "The tile directly above must not pan forward or back")
	TEST_ASSERT_EQUAL(reverse_offset[2], -5, "The lower floor should sound below")
	TEST_ASSERT_NOTNULL(received, "The five-tile vertical route must survive planar distance filtering")

/// Feed the forest pass a known 8x8 compartment with a dense patch and a clearing.
/datum/unit_test/acoustic_forest_zones/Run()
	var/datum/turf_reservation/plot = SSmapping.request_turf_block_reservation(8, 8, turf_type_override = /turf/open/floor/grass)
	TEST_ASSERT_NOTNULL(plot, "Unable to reserve an acoustic forest")
	var/datum/acoustic_system/system = allocate(/datum/acoustic_system)
	var/datum/acoustic_compartment/forest = allocate(/datum/acoustic_compartment)
	forest.turfs = plot.reserved_turfs.Copy()
	forest.room_size = length(forest.turfs)
	forest.profile = allocate(/datum/acoustic_room_profile/forest)
	var/turf/trees = plot.bottom_left_turfs[1]
	var/turf/clearing = plot.top_right_turfs[1]
	for(var/turf/tile as anything in forest.turfs)
		system.compartment_by_turf[tile] = forest
		system.room_content_summary_by_turf[tile] = list("tree" = (get_dist(tile, trees) <= 2), "bush" = 0)
	system.build_forest_acoustic_zones(forest)
	var/datum/acoustic_room_profile/dense_profile = system.room_profile_by_turf[trees]
	var/datum/acoustic_room_profile/clear_profile = system.room_profile_by_turf[clearing]
	var/tiles_assigned = length(system.acoustic_zone_by_turf)
	system.invalidate_room_profile(trees)
	qdel(plot)
	TEST_ASSERT_EQUAL(tiles_assigned, 64, "Every tile must be assigned to a zone")
	TEST_ASSERT(istype(dense_profile, /datum/acoustic_room_profile/forest), "The tree patch lost its forest profile")
	TEST_ASSERT(istype(clear_profile, /datum/acoustic_room_profile/plain), "Vegetation must not spread beyond the sampling radius")
