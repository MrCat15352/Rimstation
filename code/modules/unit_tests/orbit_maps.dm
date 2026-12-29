/// Exercise the public Orbit action and POI lifetime without a connected client.
/datum/unit_test/orbit_maps/Run()
	var/mob/dead/observer/ghost = allocate(/mob/dead/observer)
	ghost.abstract_move(run_loc_floor_bottom_left)
	var/datum/orbit_menu/menu = GLOB.orbit_menu
	var/datum/tgui/ui = allocate(/datum/tgui, ghost, menu, "Orbit")
	ui.process_status()
	TEST_ASSERT_EQUAL(ui.status, UI_INTERACTIVE, "Observers cannot open Orbit.")

	var/obj/effect/landmark/orbit_map/marker = allocate(/obj/effect/landmark/orbit_map, run_loc_floor_top_right)
	var/area/destination = get_area(marker)
	TEST_ASSERT_EQUAL(marker.name, destination.name, "An unnamed marker should use the area name.")
	var/marker_ref = REF(marker)
	var/list/data = menu.ui_static_data(ghost)
	var/count = 0
	for(var/list/entry as anything in data["maps"])
		if(entry["ref"] == marker_ref)
			count++
	TEST_ASSERT_EQUAL(count, 1, "A map destination must appear once in Maps.")
	for(var/list/entry as anything in data["misc"])
		TEST_ASSERT_NOTEQUAL(entry["ref"], marker_ref, "Maps entry duplicated in Misc.")

	var/list/request = list("ref" = marker_ref, "auto_observe" = TRUE)
	menu.ui_act("orbit", request, ui, ui.state)
	TEST_ASSERT_EQUAL(get_turf(ghost), get_turf(marker), "Orbit did not move the ghost to the map marker.")
	TEST_ASSERT_EQUAL(ghost.orbiting_ref, marker_ref, "Orbit did not select the marker.")
	TEST_ASSERT_NULL(ghost.observetarget, "Auto-observe should ignore map markers.")
	ghost.abstract_move(run_loc_floor_bottom_left)
	qdel(marker)
	TEST_ASSERT_NULL(SSpoints_of_interest.get_poi_atom_by_ref(marker_ref), "Deleted destination is still registered.")
	menu.ui_act("orbit", request, ui, ui.state)
	TEST_ASSERT_EQUAL(get_turf(ghost), run_loc_floor_bottom_left, "A stale marker reference moved the ghost.")

#ifndef MINIMAL_CENTCOM
	// Check the actual mapped destination as well as the generic marker above.
	data = menu.ui_static_data(ghost)
	var/obj/effect/landmark/orbit_map/range_marker
	for(var/list/entry as anything in data["maps"])
		var/obj/effect/landmark/orbit_map/candidate = SSpoints_of_interest.get_poi_atom_by_ref(entry["ref"])
		if(istype(get_area(candidate), /area/centcom/central_command_areas/poligon))
			range_marker = candidate
			break
	TEST_ASSERT_NOTNULL(range_marker, "Full CentCom has no firing range destination in Maps.")
	menu.ui_act("orbit", list("ref" = REF(range_marker)), ui, ui.state)
	TEST_ASSERT_EQUAL(get_turf(ghost), get_turf(range_marker), "Could not reach the CentCom range from Orbit.")
	TEST_ASSERT(locate(/obj/machinery/vending/shiptest_weapon_test) in orange(1, ghost), "Range marker should be beside the weapon vendor.")
#endif
