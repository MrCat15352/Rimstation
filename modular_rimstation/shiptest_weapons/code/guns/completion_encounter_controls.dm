/obj/projectile/temp/shiptest_basilisk/super/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	if(isliving(target) && blocked < 100)
		var/mob/living/affected = target
		affected.set_timed_status_effect(10 SECONDS, /datum/status_effect/jitter)

/obj/projectile/bullet/shiptest_chaos_bomb/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	explosion(target, flame_range = 2, explosion_cause = src)
	return BULLET_ACT_HIT

/obj/projectile/shiptest_goliath_shard
	var/crystal_effect_type = /obj/effect/goliath_tentacle/shiptest_crystal

/obj/projectile/shiptest_goliath_shard/can_hit_target(atom/target, direct_target = FALSE, ignore_loc = FALSE, cross_failed = FALSE)
	var/mob/living/fauna = target
	if(istype(fauna) && (FACTION_MINING in fauna.faction))
		return FALSE
	return ..()

/obj/projectile/shiptest_goliath_shard/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	if(crystal_effect_type)
		new crystal_effect_type(get_turf(target), firer)

/obj/projectile/shiptest_goliath_shard/crusher
	crystal_effect_type = /obj/effect/temp_visual/shiptest_crystal_trace

/obj/projectile/shiptest_goliath_shard/crusher/can_hit_target(atom/target, direct_target = FALSE, ignore_loc = FALSE, cross_failed = FALSE)
	var/mob/living/fauna = target
	if(istype(fauna))
		return (FACTION_MINING in fauna.faction) && !QDELETED(fauna)
	return isturf(target) && ..()

/obj/effect/goliath_tentacle/shiptest_crystal
	name = "crystalline spire"

/obj/effect/temp_visual/shiptest_crystal_trace
	name = "crystalline shard"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "crystal_shard"
	duration = 0.6 SECONDS

/obj/projectile/shiptest_roach_spit/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	var/mob/living/carbon/caught = target
	if(istype(caught) && blocked < 100)
		caught.damage_clothes(rand(3, 7), damage_flag = BURN)
		radiation_pulse(caught, max_range = 0, threshold = RAD_FULL_INSULATION)

/obj/item/mod/module/shiptest_mining_bomb
	desc = "Launches a small delayed blasting charge from a powered MODsuit. Built for mining rock."
	module_type = MODULE_ACTIVE
	use_energy_cost = DEFAULT_CHARGE_DRAIN * 8
	cooldown_time = 3 SECONDS
	incompatible_modules = list(/obj/item/mod/module/shiptest_mining_bomb)

/obj/item/mod/module/shiptest_mining_bomb/on_select_use(atom/target)
	. = ..()
	if(!.)
		return
	var/mob/living/wearer = mod.wearer
	var/turf/origin = get_turf(wearer)
	if(!origin || !get_turf(target))
		return FALSE
	var/obj/projectile/bullet/shiptest_mining_bomb/bomb = new(origin)
	bomb.firer = wearer
	bomb.fired_from = src
	bomb.aim_projectile(target, origin)
	playsound(src, 'sound/items/weapons/gun/general/grenade_launch.ogg', 75, TRUE)
	INVOKE_ASYNC(bomb, TYPE_PROC_REF(/obj/projectile, fire))
	return TRUE

/obj/projectile/bullet/shiptest_mining_bomb
	var/has_dropped_charge = FALSE

/obj/projectile/bullet/shiptest_mining_bomb/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	drop_mining_charge()

/obj/projectile/bullet/shiptest_mining_bomb/on_range()
	drop_mining_charge()
	return ..()

/obj/projectile/bullet/shiptest_mining_bomb/proc/drop_mining_charge()
	if(has_dropped_charge)
		return
	has_dropped_charge = TRUE
	var/turf/impact = get_turf(src)
	if(impact)
		new /obj/structure/shiptest_mining_charge(impact)

/obj/structure/shiptest_mining_charge
	name = "mining charge"
	desc = "A timed mining charge launched from a MODsuit."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "mine_bomb"
	anchored = TRUE
	resistance_flags = FIRE_PROOF | LAVA_PROOF
	light_range = 1
	light_power = 1
	light_color = COLOR_LIGHT_ORANGE

/obj/structure/shiptest_mining_charge/Initialize(mapload)
	. = ..()
	addtimer(CALLBACK(src, PROC_REF(warn_before_detonation)), 0.5 SECONDS)

/obj/structure/shiptest_mining_charge/proc/warn_before_detonation()
	set_light(2, 1, COLOR_LIGHT_ORANGE)
	addtimer(CALLBACK(src, PROC_REF(explode_mining_charge)), 1 SECONDS)

/obj/structure/shiptest_mining_charge/proc/explode_mining_charge()
	visible_message(span_danger("[src] bursts!"))
	playsound(src, 'sound/effects/explosion/explosion1.ogg', 75, TRUE)
	for(var/turf/closed/mineral/rock in circle_range_turfs(src, 2))
		rock.gets_drilled()
	for(var/mob/living/victim in range(1, src))
		var/damage = (FACTION_MINING in victim.faction) ? 48 : 12
		victim.apply_damage(damage, BRUTE)
	for(var/obj/object in range(1, src))
		if(object != src)
			object.take_damage(15, BRUTE, BOMB)
	qdel(src)
