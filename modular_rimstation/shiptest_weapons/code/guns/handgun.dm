/obj/item/gun/ballistic/automatic/pistol/shiptest
	shiptest_controls = TRUE
	abstract_type = /obj/item/gun/ballistic/automatic/pistol/shiptest
	desc_controls = "Use in hand to grip with two hands. Right-click in hand to cycle the slide. Use Aim while gripping with both hands."
	vary_fire_sound = FALSE
	fire_delay = 0.2 SECONDS
	light_range = 1
	light_color = COLOR_VERY_SOFT_YELLOW
	min_recoil = 0
	click_on_low_ammo = FALSE
	burst_fire_selection = FALSE
	/// A pistol carried inside an attachment takes its handling controls from the host.
	var/use_pistol_grip = TRUE
	/// Delayed stability after taking a two-handed grip.
	var/wield_timer
	var/grip_settle_delay = 0.2 SECONDS
	/// Spread after taking a steady two-handed grip.
	var/wielded_spread = 5
	/// Recoil after taking a steady two-handed grip.
	var/wielded_recoil = 0
	/// Extra movement cost for holding this model in two hands.
	var/grip_slowdown = 0.1

/obj/item/gun/ballistic/automatic/pistol/shiptest/Initialize(mapload)
	. = ..()
	if(!use_pistol_grip)
		return
	AddComponent(/datum/component/two_handed)
	AddComponent(/datum/component/scope/shiptest_pistol, range_modifier = 2/7.5, zoom_method = ZOOM_METHOD_ITEM_ACTION, item_action_type = /datum/action/item_action/shiptest_pistol_aim)
	RegisterSignal(src, COMSIG_TWOHANDED_WIELD, PROC_REF(on_shiptest_wield))
	RegisterSignal(src, COMSIG_TWOHANDED_UNWIELD, PROC_REF(on_shiptest_unwield))

/obj/item/gun/ballistic/automatic/pistol/shiptest/Destroy()
	if(HAS_TRAIT(src, TRAIT_WIELDED) && ismob(loc))
		var/mob/holder = loc
		holder.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_pistol_grip)
	if(wield_timer)
		deltimer(wield_timer)
	return ..()

/obj/item/gun/ballistic/automatic/pistol/shiptest/proc/on_shiptest_wield(datum/source, mob/user)
	SIGNAL_HANDLER
	user.add_or_update_variable_movespeed_modifier(/datum/movespeed_modifier/shiptest_pistol_grip, multiplicative_slowdown = grip_slowdown)
	wield_timer = addtimer(CALLBACK(src, PROC_REF(set_wielded_stability)), max(grip_settle_delay, world.tick_lag), TIMER_STOPPABLE)

/obj/item/gun/ballistic/automatic/pistol/shiptest/proc/on_shiptest_unwield(datum/source, mob/user)
	SIGNAL_HANDLER
	user.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_pistol_grip)
	if(wield_timer)
		deltimer(wield_timer)
		wield_timer = null
	spread = initial(spread)
	recoil = initial(recoil)

/obj/item/gun/ballistic/automatic/pistol/shiptest/proc/set_wielded_stability()
	wield_timer = null
	if(HAS_TRAIT(src, TRAIT_WIELDED))
		spread = wielded_spread
		recoil = wielded_recoil

/datum/movespeed_modifier/shiptest_pistol_grip
	variable = TRUE
	multiplicative_slowdown = 0.1

/datum/movespeed_modifier/shiptest_pistol_aim
	multiplicative_slowdown = 0.1

/datum/action/item_action/shiptest_pistol_aim
	name = "Aim"
	button_icon_state = "sniper_zoom"

/datum/component/scope/shiptest_pistol/RegisterWithParent()
	. = ..()
	RegisterSignal(parent, SIGNAL_REMOVETRAIT(TRAIT_WIELDED), PROC_REF(on_unwielded))

/datum/component/scope/shiptest_pistol
	var/aim_movespeed_modifier = /datum/movespeed_modifier/shiptest_pistol_aim

/datum/component/scope/shiptest_pistol/zoom(mob/user)
	if(!can_aim(user))
		return FALSE
	. = ..()
	if(.)
		user.add_movespeed_modifier(aim_movespeed_modifier)

/datum/component/scope/shiptest_pistol/proc/can_aim(mob/user)
	var/obj/item/gun/ballistic/automatic/pistol/shiptest/pistol = parent
	return user.get_active_held_item() == pistol && HAS_TRAIT(pistol, TRAIT_WIELDED) && !pistol.wield_timer

/datum/component/scope/shiptest_pistol/stop_zooming(mob/user)
	if(!tracker)
		return
	user.remove_movespeed_modifier(aim_movespeed_modifier)
	return ..()

/obj/item/gun/ballistic/automatic/pistol/shiptest/attack_self(mob/living/user)
	// The native ballistic handler uses the primary action to rack the slide.
	return SEND_SIGNAL(src, COMSIG_ITEM_ATTACK_SELF, user) & COMPONENT_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/automatic/pistol/shiptest/attack_self_secondary(mob/user, modifiers)
	if(bolt_locked)
		drop_bolt(user)
	else if(recent_rack <= world.time)
		recent_rack = world.time + rack_delay
		rack(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/automatic/pistol/shiptest/chamber_round(spin_cylinder, replace_new_round)
	// The first round in the chamber comes out of the factory load.
	return ..(spin_cylinder, FALSE)

/obj/item/gun/ballistic/automatic/pistol/shiptest/eject_magazine(mob/user, display_message = TRUE, obj/item/ammo_box/magazine/tac_load = null)
	if(!tac_load)
		return ..()
	..(user, display_message, null)
	var/atom/reload_target = get_reload_target()
	if(!do_after(user, 1 SECONDS, target = reload_target, show_progress = FALSE) || reload_target != get_reload_target())
		balloon_alert(user, "reload interrupted!")
		return FALSE
	if(magazine || !user.is_holding(tac_load))
		return FALSE
	return insert_magazine(user, tac_load, display_message = FALSE)

/// The object players interact with while changing this weapon's magazine.
/obj/item/gun/ballistic/automatic/pistol/shiptest/proc/get_reload_target()
	return src

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable
	abstract_type = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable
	/// Some built-in weapons are serviced as part of their host attachment.
	var/wear_rate = 1
	var/wear_minor_threshold = 300
	var/wear_major_threshold = 700
	var/wear_maximum = 900

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/shiptest_gun_condition, wear_rate = wear_rate, minor_threshold = wear_minor_threshold, major_threshold = wear_major_threshold, maximum = wear_maximum)

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/give_gun_safeties()
	AddComponent(/datum/component/gun_safety/shiptest, TRUE)

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	var/datum/component/shiptest_gun_condition/condition = GetComponent(/datum/component/shiptest_gun_condition)
	condition.record_shot()
	return ..()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/handle_chamber(empty_chamber = TRUE, from_firing = TRUE, chamber_next_round = TRUE)
	if(from_firing && chamber_next_round)
		var/datum/component/shiptest_gun_condition/condition = GetComponent(/datum/component/shiptest_gun_condition)
		chamber_next_round = !condition.try_jam()
	return ..(empty_chamber, from_firing, chamber_next_round)

/datum/component/gun_safety/shiptest/check_if_we_can_actually_shooty(obj/item/gun/source, mob/living/user, atom/target, flag, params)
	SIGNAL_HANDLER
	if(!safety_currently_on || (flag && (target in user.contents || !ismob(target))))
		return NONE
	source.balloon_alert(user, "safety is on!")
	return COMPONENT_CANCEL_GUN_FIRE

/obj/item/gun_maintenance_supplies/shiptest
	name = "firearm maintenance kit"
	icon = 'modular_rimstation/shiptest_weapons/icons/maintenance_kits.dmi'
	icon_state = "repair_kit"
	desc = "A toolkit containing everything needed to scrub the frontier-gunk out of a gun. Unload the gun before cleaning it."
	uses = 5
	max_uses = 5
	custom_materials = list(/datum/material/iron = 500)
	var/wear_reduction = 400
	var/cleaning_time = 20 SECONDS

/obj/item/gun_maintenance_supplies/shiptest/small
	name = "firearm maintenance small kit"
	desc = "A minimal firearm maintenance kit with 15 uses, specifically designed for lubricating moving parts."
	icon_state = "repair_kit_small"
	w_class = WEIGHT_CLASS_NORMAL
	uses = 15
	max_uses = 15
	custom_materials = list(/datum/material/iron = 375)
	wear_reduction = 200
	cleaning_time = 5 SECONDS

/obj/item/gun_maintenance_supplies/shiptest/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	var/obj/item/gun/ballistic/gun = interacting_with
	if(!istype(gun))
		return NONE
	var/datum/component/shiptest_gun_condition/condition = gun.GetComponent(/datum/component/shiptest_gun_condition)
	if(!condition)
		return NONE
	if(!uses)
		balloon_alert(user, "kit is empty!")
		return ITEM_INTERACT_BLOCKING
	if(!condition.gun_wear)
		balloon_alert(user, "already in good condition!")
		return ITEM_INTERACT_BLOCKING
	var/datum/component/gun_safety/safety = gun.GetComponent(/datum/component/gun_safety/shiptest)
	if(safety?.safety_currently_on)
		gun.balloon_alert(user, "disable the safety first!")
		return ITEM_INTERACT_BLOCKING
	playsound(src, 'sound/misc/slip.ogg', 15, TRUE, -8)
	if(!do_after(user, cleaning_time, target = gun, extra_checks = CALLBACK(condition, TYPE_PROC_REF(/datum/component/shiptest_gun_condition, can_continue_cleaning), user)))
		return ITEM_INTERACT_BLOCKING
	if(QDELETED(src) || QDELETED(condition) || !uses || !condition.gun_wear)
		return ITEM_INTERACT_BLOCKING
	gun.wash(CLEAN_SCRUB)
	condition.gun_wear = max(0, condition.gun_wear - wear_reduction)
	uses--
	gun.balloon_alert(user, "maintenance complete")
	return ITEM_INTERACT_SUCCESS
