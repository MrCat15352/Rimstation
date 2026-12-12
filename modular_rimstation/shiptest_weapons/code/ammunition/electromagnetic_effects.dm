/obj/projectile/beam/shiptest/hitscan
	hitscan = TRUE
	var/shiptest_beam_decay = 1
	var/shiptest_ap_decay = 1
	var/shiptest_tiles_travelled = 0

/obj/projectile/beam/shiptest/hitscan/reduce_range()
	. = ..()
	shiptest_tiles_travelled++
	if(shiptest_tiles_travelled < 4 || (shiptest_beam_decay == 1 && shiptest_ap_decay == 1))
		return
	var/turf/beam_turf = get_turf(src)
	var/datum/gas_mixture/air = beam_turf?.return_air()
	if(air?.return_pressure() >= 50)
		damage *= shiptest_beam_decay
		armour_penetration *= shiptest_ap_decay

/obj/projectile/energy/shiptest/trap/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	var/turf/location = get_turf(target)
	if(!location)
		return
	var/obj/item/restraints/legcuffs/beartrap/snare = new /obj/item/restraints/legcuffs/beartrap/energy(location)
	if(blocked < 100 && iscarbon(target))
		snare.spring_trap(target, ignore_movetypes = TRUE, hit_prone = TRUE)

/obj/projectile/energy/shiptest/trap/on_range()
	var/turf/location = get_turf(src)
	if(location)
		new /obj/item/restraints/legcuffs/beartrap/energy(location)
	return ..()

/obj/projectile/energy/shiptest/proc/apply_cryogelida(mob/living/carbon/victim, temperature_loss, blood_loss)
	if(victim.bodytemperature > victim.get_body_temp_normal() + 10)
		victim.adjust_brute_loss(max(0, (victim.bodytemperature - BODYTEMP_NORMAL) / 5))
		victim.bodytemperature = victim.get_body_temp_normal()
		victim.reagents?.remove_all(50)
		victim.emote("scream")
		victim.blood_volume = max(0, victim.blood_volume - blood_loss)
		new /obj/effect/decal/cleanable/blood(get_turf(victim))
	victim.adjust_eye_blur(5)
	victim.adjust_bodytemperature(-temperature_loss)

/obj/projectile/energy/shiptest/freeze/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(blocked < 100 && iscarbon(target))
		var/mob/living/carbon/victim = target
		apply_cryogelida(victim, 20, 40)
		victim.adjust_fire_loss(3)

/obj/projectile/energy/shiptest/frostbite/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(blocked < 100 && iscarbon(target))
		apply_cryogelida(target, 25, 80)

/obj/projectile/energy/shiptest/proc/apply_plasma_heat(mob/living/carbon/victim)
	if(victim.bodytemperature >= victim.get_body_temp_normal() - 10)
		return
	var/thermal_shock = max(0, (BODYTEMP_NORMAL - victim.bodytemperature) / 10)
	victim.adjust_brute_loss(thermal_shock)
	victim.adjust_stamina_loss(thermal_shock)
	victim.adjust_eye_blur(5)
	victim.bodytemperature = victim.get_body_temp_normal()
	victim.emote("scream")

/obj/projectile/energy/shiptest/burn/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(blocked < 100 && iscarbon(target))
		apply_plasma_heat(target)

/obj/projectile/energy/shiptest/immolate/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(blocked < 100 && iscarbon(target))
		var/mob/living/carbon/victim = target
		apply_plasma_heat(victim)
		victim.adjust_bodytemperature(333)
		victim.adjust_fire_stacks(5)
		victim.ignite_mob()
	var/turf/open/location = get_turf(target)
	if(istype(location))
		location.hotspot_expose(700, 50, 1)

/obj/projectile/bullet/shiptest/powered/gauss/rod/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(blocked >= 100 || !isliving(target))
		return
	var/mob/living/victim = target
	victim.safe_throw_at(get_edge_target_turf(victim, dir), 4, 2)
