/obj/item/shiptest_cm23_laser_sight
	name = "CM-23 rail laser sight"
	desc = "A detachable laser sight that improves the CM-23's stability and accuracy."
	icon = 'modular_rimstation/shiptest_weapons/icons/cm23_laser.dmi'
	icon_state = "laserpointer"
	w_class = WEIGHT_CLASS_SMALL
	var/laser_on = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23
	var/obj/item/shiptest_cm23_laser_sight/laser_sight
	var/datum/action/item_action/shiptest_cm23_laser/laser_action

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	attach_laser(new /obj/item/shiptest_cm23_laser_sight(src))

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/Destroy()
	QDEL_NULL(laser_sight)
	return ..()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/proc/attach_laser(obj/item/shiptest_cm23_laser_sight/new_sight)
	laser_sight = new_sight
	laser_action = add_item_action(/datum/action/item_action/shiptest_cm23_laser)
	update_laser_profile()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/update_overlays()
	. = ..()
	if(!laser_sight)
		return
	var/mutable_appearance/laser_overlay = mutable_appearance(laser_sight.icon, laser_sight.laser_on ? "laserpointer-on-attached" : "laserpointer-attached")
	laser_overlay.pixel_w = 18
	laser_overlay.pixel_z = 18
	. += laser_overlay

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!istype(tool, /obj/item/shiptest_cm23_laser_sight))
		return ..()
	if(laser_sight)
		balloon_alert(user, "rail occupied!")
		return ITEM_INTERACT_BLOCKING
	if(!user.transferItemToLoc(tool, src))
		return ITEM_INTERACT_BLOCKING
	attach_laser(tool)
	balloon_alert(user, "laser sight fitted")
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/click_alt(mob/user)
	if(!laser_sight || !user.is_holding(src))
		return ..()
	var/obj/item/shiptest_cm23_laser_sight/removed_sight = laser_sight
	removed_sight.forceMove(drop_location())
	user.put_in_hands(removed_sight)
	balloon_alert(user, "laser sight removed")
	return CLICK_ACTION_SUCCESS

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/Exited(atom/movable/gone, direction)
	. = ..()
	if(!laser_sight || gone != laser_sight)
		return
	if(!QDELETED(laser_sight))
		laser_sight.laser_on = FALSE
	laser_sight = null
	remove_item_action(laser_action)
	laser_action = null
	if(!QDELETED(src))
		update_laser_profile()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/on_shiptest_unwield(datum/source, mob/user)
	. = ..()
	if(laser_sight?.laser_on)
		spread = max(0, spread - 3)

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/proc/update_laser_profile()
	var/laser_on = laser_sight?.laser_on
	var/reduction = laser_on ? 3 : 0
	wielded_spread = max(0, initial(wielded_spread) - reduction)
	grip_settle_delay = max(0, initial(grip_settle_delay) + (laser_sight ? 0.1 SECONDS : 0) - (laser_on ? 0.3 SECONDS : 0))
	spread = HAS_TRAIT(src, TRAIT_WIELDED) && !wield_timer ? wielded_spread : max(0, initial(spread) - reduction)
	update_appearance(UPDATE_OVERLAYS)

/datum/action/item_action/shiptest_cm23_laser
	name = "Toggle Laser Sight"
	button_icon = 'modular_rimstation/shiptest_weapons/icons/cm23_laser.dmi'
	button_icon_state = "laserpointer"

/datum/action/item_action/shiptest_cm23_laser/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/pistol = target
	if(!pistol.laser_sight || !owner.is_holding(pistol))
		return FALSE
	pistol.laser_sight.laser_on = !pistol.laser_sight.laser_on
	pistol.update_laser_profile()
	playsound(pistol, pistol.laser_sight.laser_on ? 'modular_rimstation/shiptest_weapons/sound/magin.ogg' : 'modular_rimstation/shiptest_weapons/sound/magout.ogg', 40, TRUE)
	return TRUE
