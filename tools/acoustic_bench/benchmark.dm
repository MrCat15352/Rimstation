// Local acoustic benchmark for BYOND 516, appended to a temporary test project.
/datum/unit_test/acoustic_tracy_bench/Run()
	var/datum/acoustic_system/system = GLOB.acoustic_system
	var/turf/origin = run_loc_floor_bottom_left
	var/turf/near = get_step(origin, EAST)
	var/turf/far = locate(origin.x + 10, origin.y + 2, origin.z)
	var/mob/living/carbon/human/turner = allocate(/mob/living/carbon/human/consistent)
	var/list/close_targets = list()
	close_targets[near] = TRUE
	var/list/targets = list()
	targets[near] = TRUE
	targets[far] = TRUE
	var/profile = /datum/acoustic_event_profile/weapon_report
	var/list/bands = list()
	var/list/distances = list()
	system.get_transmission(origin, null, 22.5, null, bands, distances, profile, targets)
	var/list/received = bands[far]
	log_world("RZW_BENCH distance=[distances[far]] bands=[json_encode(received)]")
	for(var/trial in 1 to 5)
		CHECK_TICK
		var/start = TICK_USAGE
		for(var/i in 1 to 60)
			get_generated_map_sound_listeners(origin, 18.75)
		var/empty_ms = TICK_USAGE_TO_MS(start)
		CHECK_TICK
		start = TICK_USAGE
		for(var/i in 1 to 100)
			playsound(origin, 'sound/items/weapons/gun/pistol/shot.ogg', 0, FALSE)
		var/routine_ms = TICK_USAGE_TO_MS(start)
		CHECK_TICK
		start = TICK_USAGE
		for(var/i in 1 to 5000)
			system.get_host_adapter().is_cave_terrain_turf(origin)
		var/terrain_ms = TICK_USAGE_TO_MS(start)
		CHECK_TICK
		start = TICK_USAGE
		var/nodes = system.transmission_nodes_expanded
		for(var/i in 1 to 4)
			system.get_transmission(origin, null, 22.5, null, bands, distances, profile, targets)
		nodes = system.transmission_nodes_expanded - nodes
		var/route_ms = TICK_USAGE_TO_MS(start)
		CHECK_TICK
		start = TICK_USAGE
		var/searches = system.transmission_searches
		var/rooms = system.automatic_compartments_assigned
		for(var/i in 1 to 10)
			turner.setDir(i % 2 ? NORTH : SOUTH)
			system.get_transmission_snapshot(origin, 7.5, profile, close_targets)
		var/turn_ms = TICK_USAGE_TO_MS(start)
		log_world("RZW_BENCH n=[trial] fallback60=[empty_ms] routine100=[routine_ms] terrain5000=[terrain_ms] graph4=[route_ms] nodes=[nodes] turn10=[turn_ms] searches=[system.transmission_searches - searches] rooms=[system.automatic_compartments_assigned - rooms]")
