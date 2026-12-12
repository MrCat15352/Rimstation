/obj/projectile/bullet/shiptest/game/c38/ashwine/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(blocked >= 100 || !isliving(target))
		return
	var/mob/living/victim = target
	victim.set_timed_status_effect(10 SECONDS, /datum/status_effect/jitter)
	victim.set_timed_status_effect(10 SECONDS, /datum/status_effect/dizziness, only_if_higher = TRUE)
	victim.adjust_drugginess(10)

/obj/projectile/bullet/shiptest/game/c38/shock/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(blocked >= 100)
		return
	if(isliving(target))
		var/mob/living/victim = target
		do_sparks(5, FALSE, victim)
		victim.electrocute_act(5, src, siemens_coeff = 1, flags = SHOCK_NOSTUN | SHOCK_TESLA)
	else
		tesla_zap(source = target, zap_range = 5, power = 2 KILO JOULES, cutoff = 1 KILO JOULES, zap_flags = ZAP_MOB_DAMAGE)

/obj/projectile/bullet/shiptest/game/c38/force/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(blocked >= 100 || !isliving(target))
		return
	var/mob/living/victim = target
	var/turf/destination = get_edge_target_turf(victim, get_dir(src, get_step_away(victim, src)))
	victim.safe_throw_at(destination, 2, 2)

/obj/projectile/bullet/shiptest/game/a4570/explosive/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	explosion(target, -1, 0, 1)

/obj/projectile/bullet/shiptest/game/p50/soporific/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(blocked >= 100 || !isliving(target))
		return
	var/mob/living/victim = target
	victim.Sleeping(40 SECONDS)
