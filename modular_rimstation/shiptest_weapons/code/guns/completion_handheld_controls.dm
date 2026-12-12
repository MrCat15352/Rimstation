/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_trabuco/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(!fire_cd && !firing_burst && can_shoot() && prob(magazine.ammo_count() * 10) && prob(10))
		to_chat(user, span_userdanger("The shotgun misfires and explodes!"))
		log_combat(user, src, "misfired", addition = "at [AREACOORD(src)]")
		user.take_bodypart_damage(0, 50)
		explosion(src, heavy_impact_range = 2, light_impact_range = 4, flame_range = 6, explosion_cause = src)
		if(QDELETED(src))
			return NONE
	return ..()
