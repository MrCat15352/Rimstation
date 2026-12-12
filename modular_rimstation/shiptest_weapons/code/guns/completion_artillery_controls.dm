/obj/machinery/shiptest_artillery
	anchored = TRUE
	density = TRUE
	use_power = NO_POWER_USE
	var/can_be_unanchored = TRUE
	var/artillery_caliber = "150 mm"
	var/minimum_range = 15
	var/maximum_range = 1000
	var/spread = 1
	var/max_spread = 2
	var/offset_per_turfs = 15
	var/cool_off_time = 10 SECONDS
	var/reload_time = 1 SECONDS
	var/fire_sound
	var/reload_sound
	var/fall_sound
	var/obj/item/shiptest_artillery_kit/packed_type
	var/turf/destination
	var/being_loaded = FALSE
	COOLDOWN_DECLARE(next_shot)

/obj/machinery/shiptest_artillery/attack_hand(mob/living/user, list/modifiers)
	. = ..()
	if(.)
		return
	var/initial_x = destination?.x
	var/initial_y = destination?.y
	var/coord_x = tgui_input_number(user, "Set map X on this level.", name, initial_x, world.maxx, 1)
	if(isnull(coord_x))
		return TRUE
	var/coord_y = tgui_input_number(user, "Set map Y on this level.", name, initial_y, world.maxy, 1)
	if(isnull(coord_y) || !can_interact(user))
		return TRUE
	var/turf/proposed = locate(round(coord_x), round(coord_y), z)
	if(!valid_impact_turf(proposed))
		balloon_alert(user, "invalid target")
		return TRUE
	destination = proposed
	to_chat(user, span_notice("Target set to [proposed.x], [proposed.y]."))
	return TRUE

/obj/machinery/shiptest_artillery/proc/valid_impact_turf(turf/candidate)
	if(!candidate || candidate.z != z || isindestructiblewall(candidate))
		return FALSE
	var/distance = get_dist(src, candidate)
	return distance >= minimum_range && distance <= maximum_range

/obj/machinery/shiptest_artillery/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	var/obj/item/shiptest_artillery_shell/shell = tool
	if(!istype(shell))
		return ..()
	if(!shell.shell_projectile || (shell.shell_caliber != artillery_caliber && !(artillery_caliber == "150 mm" && istype(shell, /obj/item/shiptest_artillery_shell/flare))))
		balloon_alert(user, "shell doesn't fit!")
		return ITEM_INTERACT_BLOCKING
	if(!anchored || !valid_impact_turf(destination))
		balloon_alert(user, anchored ? "set target coordinates first!" : "anchor it first!")
		return ITEM_INTERACT_BLOCKING
	if(being_loaded || !COOLDOWN_FINISHED(src, next_shot))
		balloon_alert(user, "barrel unavailable!")
		return ITEM_INTERACT_BLOCKING
	var/turf/aimed_turf = destination
	being_loaded = TRUE
	playsound(src, reload_sound, 50, TRUE)
	var/loaded = do_after(user, reload_time, src)
	being_loaded = FALSE
	if(!loaded || !anchored || !valid_impact_turf(aimed_turf) || !user.transferItemToLoc(shell, src))
		return ITEM_INTERACT_BLOCKING
	var/scatter = min(max_spread, round(get_dist(src, aimed_turf) / offset_per_turfs) + spread)
	var/list/turf/possible_impacts = list()
	for(var/turf/candidate in RANGE_TURFS(scatter, aimed_turf))
		if(valid_impact_turf(candidate))
			possible_impacts += candidate
	fire_shell(shell, pick(possible_impacts), user)
	return ITEM_INTERACT_SUCCESS

/obj/machinery/shiptest_artillery/wrench_act(mob/living/user, obj/item/tool)
	if(!can_be_unanchored || being_loaded || !COOLDOWN_FINISHED(src, next_shot))
		return NONE
	if(!tool.use_tool(src, user, 8 SECONDS, volume = 50) || being_loaded || !COOLDOWN_FINISHED(src, next_shot))
		return ITEM_INTERACT_BLOCKING
	set_anchored(!anchored)
	var/state = anchored ? initial(icon_state) : replacetext(initial(icon_state), "_deployed", "")
	if(icon_exists(icon, state))
		icon_state = state
	return ITEM_INTERACT_SUCCESS

/obj/machinery/shiptest_artillery/examine(mob/user)
	. = ..()
	. += span_notice("Use an empty hand to set coordinates on this level. Load a compatible shell to fire.")
	if(destination)
		. += span_notice("Target coordinates are [destination.x], [destination.y].")
	if(packed_type)
		. += span_notice("Alt-click to pack the weapon.")

/obj/machinery/shiptest_artillery/click_alt(mob/user)
	if(!packed_type || being_loaded || !Adjacent(user) || !COOLDOWN_FINISHED(src, next_shot))
		return CLICK_ACTION_BLOCKING
	if(!do_after(user, 5 SECONDS, src) || being_loaded || !COOLDOWN_FINISHED(src, next_shot))
		return CLICK_ACTION_BLOCKING
	var/obj/item/shiptest_artillery_kit/kit = new packed_type(drop_location())
	user.put_in_hands(kit)
	qdel(src)
	return CLICK_ACTION_SUCCESS

/obj/machinery/shiptest_artillery/proc/fire_shell(obj/item/shiptest_artillery_shell/shell, turf/impact, mob/living/user)
	COOLDOWN_START(src, next_shot, cool_off_time)
	playsound(src, fire_sound, 50, TRUE)
	var/state = "[icon_state]_fire"
	if(icon_exists(icon, state))
		flick(state, src)
	var/turf/origin = get_turf(src)
	var/obj/projectile/bullet/shiptest_artillery/shot = new shell.shell_projectile(origin)
	shot.range = max(1, round(sqrt((origin.x - impact.x) ** 2 + (origin.y - impact.y) ** 2)))
	shot.destination = impact
	shot.incoming_sound = fall_sound
	shot.firer = user
	shot.fired_from = src
	shot.aim_projectile(impact, origin)
	log_combat(user, src, "fired [shell.name]", addition = "at [AREACOORD(impact)]")
	shot.fire()
	qdel(shell)

/obj/item/shiptest_artillery_kit
	abstract_type = /obj/item/shiptest_artillery_kit
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	var/artillery_type

/obj/item/shiptest_artillery_kit/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/deployable, 5 SECONDS, artillery_type)

/obj/item/shiptest_artillery_shell
	var/shell_projectile
	var/shell_caliber = "80 mm"

/obj/item/storage/box/shiptest_artillery_rounds
	abstract_type = /obj/item/storage/box/shiptest_artillery_rounds
	var/round_type

/obj/item/storage/box/shiptest_artillery_rounds/PopulateContents()
	for(var/round_index in 1 to 3)
		new round_type(src)

/obj/projectile/bullet/shiptest_artillery
	pass_flags = ALL
	projectile_phasing = ALL
	projectile_piercing = ALL
	layer = FLY_LAYER
	damage = 0
	light_range = 1.5
	var/turf/destination
	var/incoming_sound
	var/blast_devastation = 0
	var/blast_heavy = 0
	var/blast_light = 0
	var/blast_flame = 0
	var/blast_flash = 0
	var/incendiary_radius = 0
	var/incendiary_heat = 0
	var/smoke_amount = 0
	var/flare = FALSE
	var/fragmentation

/obj/projectile/bullet/shiptest_artillery/can_hit_target(atom/target, direct_target = FALSE, ignore_loc = FALSE, cross_failed = FALSE)
	return FALSE

/obj/projectile/bullet/shiptest_artillery/CanPassThrough(atom/blocker, movement_dir, blocker_opinion)
	return TRUE

/obj/projectile/bullet/shiptest_artillery/on_range()
	var/turf/impact = destination || get_turf(src)
	if(!impact || isindestructiblewall(impact))
		return ..()
	if(incoming_sound)
		playsound(impact, incoming_sound, 75, TRUE)
	if(blast_devastation || blast_heavy || blast_light || blast_flame || blast_flash)
		explosion(impact, devastation_range = blast_devastation, heavy_impact_range = blast_heavy, light_impact_range = blast_light, flame_range = blast_flame, flash_range = blast_flash, explosion_cause = src)
	if(incendiary_radius)
		for(var/turf/open/burn_target in RANGE_TURFS(incendiary_radius, impact))
			burn_target.hotspot_expose(700 + incendiary_heat * 20, CELL_VOLUME)
	if(smoke_amount)
		var/datum/effect_system/fluid_spread/smoke/smoke = new(impact, amount = smoke_amount)
		smoke.start()
		qdel(smoke)
	if(flare)
		new /obj/effect/temp_visual/shiptest_artillery_flare(impact)
	if(fragmentation)
		var/obj/item/grenade/frag/airburst = new fragmentation(impact)
		airburst.name = "airburst shell"
		airburst.detonate()
	return ..()

/obj/effect/temp_visual/shiptest_artillery_flare
	name = "illumination flare"
	icon = 'icons/effects/effects.dmi'
	icon_state = "shieldsparkles"
	layer = FLY_LAYER
	light_range = 7
	light_power = 3
	duration = 30 SECONDS

/obj/effect/temp_visual/shiptest_artillery_flare/Initialize(mapload)
	. = ..()
	for(var/mob/living/carbon/viewer in viewers(6, src))
		viewer.flash_act(affect_silicon = FALSE)
