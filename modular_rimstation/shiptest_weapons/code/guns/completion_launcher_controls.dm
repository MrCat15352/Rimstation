/obj/projectile/bullet/rocket/shiptest/do_boom(atom/target, random_crit_gib = FALSE)
	explosion(target, heavy_impact_range = 1, light_impact_range = 2, flame_range = 4, flash_range = 1, explosion_cause = src)

/obj/item/gun/ballistic/rocketlauncher/shiptest_pm9
	backblast = FALSE

/obj/item/gun/ballistic/rocketlauncher/shiptest_mako
	backblast = FALSE
	clear_feed_after_shot = FALSE
	var/datum/component/automatic_fire/automatic_mode

/obj/item/gun/ballistic/rocketlauncher/shiptest_mako/Destroy()
	QDEL_NULL(automatic_mode)
	return ..()

/obj/item/gun/ballistic/rocketlauncher/shiptest_mako/proc/switch_mako_firemode(mob/user)
	if(!user.is_holding(src) || fire_cd)
		return FALSE
	if(automatic_mode)
		QDEL_NULL(automatic_mode)
	else
		automatic_mode = AddComponent(/datum/component/automatic_fire, autofire_shot_delay = fire_delay)
	refresh_shiptest_rate()
	playsound(src, SFX_FIRE_MODE_SWITCH, 50, TRUE)
	balloon_alert(user, automatic_mode ? "automatic" : "single shot")
	return TRUE

/obj/item/gun/ballistic/rocketlauncher/shiptest_mako/update_overlays()
	. = ..()
	. -= "rocketlauncher_loaded"
	if(get_ammo() && icon_exists(icon, "mako_mag"))
		. += "mako_mag"

/datum/action/item_action/shiptest_mako_firemode
	parent_type = /datum/action/item_action/shiptest_rate
	name = "Switch Mako Firing Mode"
	desc = "Switch between single shots and automatic fire."

/datum/action/item_action/shiptest_mako_firemode/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/rocketlauncher/shiptest_mako/launcher = target
	return launcher.switch_mako_firemode(owner)

/obj/item/gun/grenadelauncher/shiptest/attack_self_secondary(mob/user, modifiers)
	unload_grenade(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/grenadelauncher/shiptest/examine(mob/user)
	. = ..()
	. += span_notice("Right-click in hand to eject the next grenade.")

/obj/item/gun/grenadelauncher/shiptest/Exited(atom/movable/gone, direction)
	. = ..()
	grenades -= gone

/obj/item/gun/grenadelauncher/shiptest/proc/unload_grenade(mob/user)
	if(!length(grenades))
		return FALSE
	var/obj/item/grenade/removed = grenades[1]
	grenades -= removed
	removed.forceMove(drop_location())
	user.put_in_hands(removed)
	balloon_alert(user, "grenade unloaded")
	return TRUE

/obj/item/gun/grenadelauncher/shiptest/underbarrel
	abstract_type = /obj/item/gun/grenadelauncher/shiptest/underbarrel
	pinless = TRUE

/obj/item/pneumatic_cannon/speargun/Initialize(mapload)
	. = ..()
	var/static/list/magnetic_spears = typecacheof(/obj/item/throwing_star/magspear)
	allowed_typecache = magnetic_spears

/obj/item/storage/box/shiptest_magnetic_spears
	name = "box of magnetic spears"
	desc = "Contains six reusable kinetic speargun spears."

/obj/item/storage/box/shiptest_magnetic_spears/PopulateContents()
	for(var/index in 1 to 6)
		new /obj/item/throwing_star/magspear(src)

/datum/embedding/throwing_star/shiptest_magnetic_spear
	pain_mult = 8
	impact_pain_mult = 15

/obj/item/gun/ballistic/rocketlauncher/shiptest_pm9/update_overlays()
	. = ..()
	. -= "rocketlauncher_loaded"

/obj/item/gun/ballistic/rocketlauncher/shiptest_pm9/update_icon_state()
	. = ..()
	icon_state = get_ammo() ? "rocketlauncher" : "rocketlauncher_empty"

/obj/item/gun/ballistic/rocketlauncher/shiptest_hammer/update_overlays()
	. = ..()
	. -= "rocketlauncher_loaded"
