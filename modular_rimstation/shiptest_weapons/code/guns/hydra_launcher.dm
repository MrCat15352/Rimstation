/obj/item/shiptest_hydra_launcher
	name = "underbarrel 40mm grenade launcher"
	desc = "A detachable single-shot launcher for the Hydra rail. Uses 40mm HE shells. Use it in hand to unload it."
	icon = 'modular_rimstation/shiptest_weapons/icons/hydra_launcher.dmi'
	icon_state = "glauncher"
	w_class = WEIGHT_CLASS_SMALL
	var/obj/item/gun/ballistic/revolver/grenadelauncher/shiptest_hydra/launcher

/obj/item/shiptest_hydra_launcher/Initialize(mapload)
	. = ..()
	launcher = new(src)

/obj/item/shiptest_hydra_launcher/Destroy()
	QDEL_NULL(launcher)
	return ..()

/obj/item/shiptest_hydra_launcher/examine(mob/user)
	. = ..()
	. += describe_chamber()

/obj/item/shiptest_hydra_launcher/proc/describe_chamber()
	return span_notice(launcher.chambered?.loaded_projectile ? "The launcher has a live shell chambered." : "The launcher has no live shell chambered.")

/obj/item/shiptest_hydra_launcher/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!istype(tool, /obj/item/ammo_casing/a40mm) && !istype(tool, /obj/item/ammo_box/a40mm))
		return ..()
	if(launcher.chambered?.loaded_projectile)
		balloon_alert(user, "launcher already loaded!")
		return ITEM_INTERACT_BLOCKING
	if(!launcher.load_gun(tool, user))
		balloon_alert(user, "requires a live 40mm HE shell!")
		return ITEM_INTERACT_BLOCKING
	return ITEM_INTERACT_SUCCESS

/obj/item/shiptest_hydra_launcher/attack_self(mob/user, modifiers)
	launcher.unload_ammo(user)

/obj/item/gun/ballistic/revolver/grenadelauncher/shiptest_hydra
	abstract_type = /obj/item/gun/ballistic/revolver/grenadelauncher/shiptest_hydra
	name = "Hydra's underbarrel grenade launcher"
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/grenadelauncher/shiptest_hydra
	casing_ejector = TRUE
	can_suppress = FALSE
	pinless = TRUE
	pin = null

/obj/item/gun/ballistic/revolver/grenadelauncher/shiptest_hydra/give_gun_safeties()
	// The host rifle checks its pin and safety before calling this mechanism.
	return

/obj/item/ammo_box/magazine/internal/grenadelauncher/shiptest_hydra/is_compatible_round(obj/item/ammo_casing/new_round)
	return new_round?.type == /obj/item/ammo_casing/a40mm && new_round.loaded_projectile && ..()

/obj/item/gun/ballistic/automatic/shiptest_hydra/underbarrel_gl
	name = "SMR-80 \"Hydra\" (40mm launcher)"
	desc = "Scarborough Arms' modular 5.56x42mm CLIP assault rifle with an underslung 40mm grenade launcher fitted."

/obj/item/gun/ballistic/automatic/shiptest_hydra/underbarrel_gl/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	rail_launcher = new(src)
	update_launcher_appearance()

/obj/item/gun/ballistic/automatic/shiptest_hydra/Destroy()
	QDEL_NULL(rail_launcher)
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_hydra/Exited(atom/movable/gone, direction)
	. = ..()
	if(!rail_launcher || gone != rail_launcher)
		return
	rail_launcher = null
	if(!QDELETED(src))
		update_launcher_appearance()

/obj/item/gun/ballistic/automatic/shiptest_hydra/proc/update_launcher_appearance()
	// Only the SMR has separate in-hand and worn images for the launcher configuration.
	if(initial(inhand_icon_state) == "hydra")
		inhand_icon_state = rail_launcher ? "hydra_gl" : initial(inhand_icon_state)
		worn_icon_state = rail_launcher ? "hydra_gl" : initial(worn_icon_state)
	update_appearance(UPDATE_OVERLAYS)
	update_slot_icon()

/obj/item/gun/ballistic/automatic/shiptest_hydra/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/shiptest_hydra_launcher))
		var/datum/component/seclite_attachable/rail_light = GetComponent(/datum/component/seclite_attachable)
		if(rail_launcher || rail_light?.light || GetComponent(/datum/component/shiptest_underbarrel_rail))
			balloon_alert(user, "rail occupied!")
			return ITEM_INTERACT_BLOCKING
		if(!user.transferItemToLoc(tool, src))
			return ITEM_INTERACT_BLOCKING
		rail_launcher = tool
		update_launcher_appearance()
		balloon_alert(user, "launcher mounted")
		return ITEM_INTERACT_SUCCESS
	if(istype(tool, /obj/item/flashlight/seclite) && (rail_launcher || GetComponent(/datum/component/shiptest_underbarrel_rail)))
		balloon_alert(user, "rail occupied!")
		return ITEM_INTERACT_BLOCKING
	if(rail_launcher)
		if(istype(tool, /obj/item/ammo_casing/a40mm) || istype(tool, /obj/item/ammo_box/a40mm))
			return rail_launcher.item_interaction(user, tool, modifiers)
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_hydra/examine(mob/user)
	. = ..()
	if(!rail_launcher)
		. += span_notice("The rail accepts an underbarrel 40mm launcher.")
		return
	. += rail_launcher.describe_chamber()
	. += span_notice("Right-click a target to fire the launcher. Alt-right-click the rifle to unload it or Alt-click to detach it.")

/obj/item/gun/ballistic/automatic/shiptest_hydra/click_alt(mob/user)
	if(!rail_launcher || !user.is_holding(src))
		return ..()
	var/obj/item/shiptest_hydra_launcher/removing = rail_launcher
	removing.forceMove(drop_location())
	user.put_in_hands(removing)
	balloon_alert(user, "launcher detached")
	return CLICK_ACTION_SUCCESS

/obj/item/gun/ballistic/automatic/shiptest_hydra/click_alt_secondary(mob/user)
	if(rail_launcher && user.is_holding(src))
		rail_launcher.launcher.unload_ammo(user)

/obj/item/gun/ballistic/automatic/shiptest_hydra/interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	if(rail_launcher)
		return fire_launcher(interacting_with, user, list2params(modifiers))
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_hydra/ranged_interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	if(rail_launcher)
		return fire_launcher(interacting_with, user, list2params(modifiers))
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_hydra/proc/fire_launcher(atom/target, mob/living/user, params)
	if(!user.is_holding(src) || firing_burst)
		return ITEM_INTERACT_BLOCKING
	// An aimed rifle's fire signal may redirect a shot to the scope target. The launcher uses its own target.
	var/datum/component/gun_safety/safety = GetComponent(/datum/component/gun_safety/shiptest)
	if(safety?.safety_currently_on)
		balloon_alert(user, "safety is on!")
		return ITEM_INTERACT_BLOCKING
	if(!can_trigger_gun(user))
		return ITEM_INTERACT_BLOCKING
	var/result = rail_launcher.launcher.try_fire_gun(target, user, params)
	return result & ITEM_INTERACT_ANY_BLOCKER ? result : ITEM_INTERACT_BLOCKING
