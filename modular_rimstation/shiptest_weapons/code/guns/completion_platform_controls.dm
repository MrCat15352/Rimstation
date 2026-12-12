/obj/machinery/porta_turret/shiptest
	abstract_type = /obj/machinery/porta_turret/shiptest
	var/shiptest_burst_size = 1
	var/shiptest_burst_delay = 1
	var/shiptest_spread = 0
	var/shiptest_hostile_profile = FALSE
	var/shiptest_emp_protection = FALSE
	var/burst_in_progress = FALSE
	var/shiptest_faction_callout

/obj/machinery/porta_turret/shiptest/Initialize(mapload)
	if(shiptest_hostile_profile)
		use_hostile_targeting()
	. = ..()

/obj/machinery/porta_turret/shiptest/emp_act(severity)
	if(shiptest_emp_protection)
		return EMP_PROTECT_SELF | EMP_PROTECT_WIRES
	return ..()

/obj/machinery/porta_turret/shiptest/setup(obj/item/gun/turret_gun)
	. = ..()
	if(turret_gun)
		return
	stun_projectile = initial(stun_projectile)
	lethal_projectile = initial(lethal_projectile)
	stun_projectile_sound = initial(stun_projectile_sound) || stun_projectile_sound
	lethal_projectile_sound = initial(lethal_projectile_sound) || lethal_projectile_sound
	shot_delay = initial(shot_delay)
	reqpower = initial(reqpower)
	base_icon_state = initial(base_icon_state)
	update_appearance()

/obj/machinery/porta_turret/shiptest/shootAt(atom/movable/target, burst_round = FALSE, shot_spread = 0)
	if(burst_in_progress && !burst_round)
		return
	. = ..(target, burst_round, shiptest_spread)
	if(!. || burst_round || shiptest_burst_size <= 1)
		return
	burst_in_progress = TRUE
	var/datum/weakref/aimed_target = WEAKREF(target)
	addtimer(CALLBACK(src, PROC_REF(fire_burst_round), aimed_target, shiptest_burst_size - 1), max(world.tick_lag, shiptest_burst_delay))

/obj/machinery/porta_turret/shiptest/proc/fire_burst_round(datum/weakref/aimed_target, remaining_shots)
	var/atom/movable/target = aimed_target.resolve()
	if(!target || !on || !anchored || !powered() || !raised || get_dist(target, src) > scan_range || target.z != z || (machine_stat & BROKEN))
		burst_in_progress = FALSE
		return
	shootAt(target, burst_round = TRUE)
	if(remaining_shots <= 1)
		burst_in_progress = FALSE
		return
	addtimer(CALLBACK(src, PROC_REF(fire_burst_round), aimed_target, remaining_shots - 1), max(world.tick_lag, shiptest_burst_delay))

/obj/machinery/porta_turret/shiptest/examine(mob/user)
	. = ..()
	if(shiptest_faction_callout)
		. += span_notice("[shiptest_faction_callout] firing profile.")

/obj/item/shiptest_turret_kit
	abstract_type = /obj/item/shiptest_turret_kit
	desc = "Deploys a turret in the facing direction when used in hand."
	icon = 'icons/obj/weapons/turrets.dmi'
	icon_state = "syndie_off"
	w_class = WEIGHT_CLASS_BULKY
	var/turret_type

/obj/item/shiptest_turret_kit/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/deployable, 5 SECONDS, turret_type)

/obj/projectile/bullet/rocket/shiptest_breaching
	name = "breaching missile"
	damage = 30
	random_crits_enabled = FALSE

/obj/projectile/bullet/rocket/shiptest_breaching/do_boom(atom/target, random_crit_gib = FALSE)
	if(istype(target, /turf/closed) || ismecha(target) || ismachinery(target) && istype(target, /obj/machinery/door))
		explosion(target, devastation_range = 1, heavy_impact_range = 1, light_impact_range = 1, flash_range = 2, explosion_cause = src)
	else
		new /obj/item/shiptest_broken_missile(get_turf(src))

/obj/item/shiptest_broken_missile
	name = "broken missile"
	desc = "A missile with a snapped tail. It cannot be fired again."
	icon = 'icons/obj/weapons/guns/mecha_ammo.dmi'
	icon_state = "missile_br"
	w_class = WEIGHT_CLASS_TINY

/obj/item/mecha_parts/mecha_equipment/weapon/energy/laser/shiptest_carbine/get_snowflake_data()
	return list(
		"snowflake_id" = MECHA_SNOWFLAKE_ID_MODE,
		"mode" = harmful ? "Laser" : "Disabler",
		"mode_label" = "Firing Mode",
	)

/obj/item/mecha_parts/mecha_equipment/weapon/energy/laser/shiptest_carbine/handle_ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(action == "change_mode")
		switch_carbine_mode()
		return TRUE
	return ..()

/obj/item/mecha_parts/mecha_equipment/weapon/energy/laser/shiptest_carbine/attack_self(mob/user)
	. = ..()
	if(user.is_holding(src))
		switch_carbine_mode()

/obj/item/mecha_parts/mecha_equipment/weapon/energy/laser/shiptest_carbine/proc/switch_carbine_mode()
	harmful = !harmful
	projectile = harmful ? initial(projectile) : /obj/projectile/beam/disabler
	fire_sound = harmful ? initial(fire_sound) : 'sound/items/weapons/taser2.ogg'
	energy_drain = harmful ? initial(energy_drain) : initial(energy_drain) / 2

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack/shiptest_tank/Initialize(mapload)
	. = ..()
	projectiles = 0

/obj/item/mecha_ammo/shiptest_tank_shell/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/two_handed, require_twohands = TRUE)
