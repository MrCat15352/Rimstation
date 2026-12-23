/obj/item/gun/ballistic
	/// An empty factory feed for a gun with a fixed cylinder or tube.
	var/shiptest_internal_empty_type
	var/shiptest_manual_wielded_spread = 5
	var/shiptest_manual_wielded_recoil = 0
	var/shiptest_manual_wield_delay = 0.3 SECONDS
	var/shiptest_manual_grip_slowdown = 0.15
	var/shiptest_manual_aim_zoom_tiles = 2
	var/shiptest_manual_wear_rate = 1
	var/shiptest_manual_requires_grip = FALSE
	var/shiptest_manual_mag_overlay = FALSE
	var/shiptest_manual_bolt_overlay = FALSE
	var/shiptest_burst_size = 1
	var/shiptest_burst_cooldown = 0 SECONDS

/obj/item/gun/ballistic/proc/use_shiptest_empty_feed(empty_feed)
	if(!empty_feed)
		return
	if(shiptest_internal_empty_type)
		spawn_magazine_type = shiptest_internal_empty_type
	else
		spawnwithmagazine = FALSE

/obj/item/gun/ballistic/proc/install_shiptest_manual_handling()
	AddComponent(/datum/component/shiptest_gun_condition, wear_rate = shiptest_manual_wear_rate)
	AddComponent(/datum/component/two_handed)
	AddComponent(/datum/component/shiptest_manual_grip)
	AddComponent(/datum/component/scope/shiptest_manual, range_modifier = shiptest_manual_aim_zoom_tiles / 7.5, zoom_method = ZOOM_METHOD_ITEM_ACTION, item_action_type = /datum/action/item_action/shiptest_pistol_aim)

/obj/item/gun/ballistic/proc/shiptest_manual_fire_allowed(mob/living/user)
	var/datum/component/gun_safety/shiptest/safety = GetComponent(/datum/component/gun_safety/shiptest)
	if(safety?.safety_currently_on)
		return FALSE
	if(shiptest_manual_requires_grip && !HAS_TRAIT(src, TRAIT_WIELDED))
		balloon_alert(user, "requires both hands!")
		return FALSE
	return TRUE

/obj/item/gun/ballistic/proc/record_shiptest_manual_shot()
	var/datum/component/shiptest_gun_condition/condition = GetComponent(/datum/component/shiptest_gun_condition)
	condition.record_shot()

/datum/component/shiptest_manual_grip
	var/grip_timer
	var/mob/grip_user
	var/resting_spread
	var/resting_recoil

/datum/component/shiptest_manual_grip/Initialize()
	var/obj/item/gun/ballistic/gun = parent
	if(!istype(gun))
		return COMPONENT_INCOMPATIBLE
	resting_spread = gun.spread
	resting_recoil = gun.recoil

/datum/component/shiptest_manual_grip/RegisterWithParent()
	RegisterSignal(parent, COMSIG_TWOHANDED_WIELD, PROC_REF(wield))
	RegisterSignal(parent, COMSIG_TWOHANDED_UNWIELD, PROC_REF(unwield))
	RegisterSignal(parent, COMSIG_ATOM_UPDATE_OVERLAYS, PROC_REF(update_gun_overlays))

/datum/component/shiptest_manual_grip/UnregisterFromParent()
	UnregisterSignal(parent, list(COMSIG_TWOHANDED_WIELD, COMSIG_TWOHANDED_UNWIELD, COMSIG_ATOM_UPDATE_OVERLAYS))
	reset_grip()

/datum/component/shiptest_manual_grip/proc/wield(datum/source, mob/user)
	SIGNAL_HANDLER
	var/obj/item/gun/ballistic/gun = parent
	grip_user = user
	user.add_or_update_variable_movespeed_modifier(/datum/movespeed_modifier/shiptest_manual_grip, multiplicative_slowdown = gun.shiptest_manual_grip_slowdown)
	if(grip_timer)
		deltimer(grip_timer)
	grip_timer = addtimer(CALLBACK(src, PROC_REF(settle_grip)), max(gun.shiptest_manual_wield_delay, world.tick_lag), TIMER_STOPPABLE)

/datum/component/shiptest_manual_grip/proc/unwield()
	SIGNAL_HANDLER
	reset_grip()

/datum/component/shiptest_manual_grip/proc/reset_grip()
	if(grip_timer)
		deltimer(grip_timer)
		grip_timer = null
	grip_user?.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_manual_grip)
	grip_user = null
	var/obj/item/gun/ballistic/gun = parent
	gun.spread = resting_spread
	gun.recoil = resting_recoil

/datum/component/shiptest_manual_grip/proc/settle_grip()
	grip_timer = null
	var/obj/item/gun/ballistic/gun = parent
	if(HAS_TRAIT(gun, TRAIT_WIELDED))
		gun.spread = gun.shiptest_manual_wielded_spread
		gun.recoil = gun.shiptest_manual_wielded_recoil

/datum/component/shiptest_manual_grip/proc/update_gun_overlays(obj/item/gun/ballistic/gun, list/new_overlays)
	SIGNAL_HANDLER
	if(gun.shiptest_manual_mag_overlay && gun.magazine)
		var/state = "[gun.icon_state]_mag_[gun.magazine.base_icon_state]"
		if(icon_exists(gun.icon, state))
			new_overlays += state
	if(gun.shiptest_manual_bolt_overlay && gun.bolt_locked && icon_exists(gun.icon, "[gun.icon_state]_bolt"))
		new_overlays += "[gun.icon_state]_bolt"

/datum/movespeed_modifier/shiptest_manual_grip
	variable = TRUE
	multiplicative_slowdown = 0.15

/datum/component/scope/shiptest_manual
	parent_type = /datum/component/scope/shiptest_pistol

/datum/component/scope/shiptest_manual/can_aim(mob/user)
	var/obj/item/gun/ballistic/gun = parent
	var/datum/component/shiptest_manual_grip/grip = gun.GetComponent(/datum/component/shiptest_manual_grip)
	return user.get_active_held_item() == gun && HAS_TRAIT(gun, TRAIT_WIELDED) && !grip?.grip_timer

/obj/item/gun/ballistic/revolver/shiptest_service
	shiptest_controls = TRUE
	abstract_type = /obj/item/gun/ballistic/revolver/shiptest_service
	semi_auto = TRUE
	mag_display = FALSE
	show_bolt_icon = FALSE
	min_recoil = 0
	var/shiptest_single_action = FALSE
	var/shiptest_hammer_cocked = FALSE
	worn_icon_state = "gun"

/obj/item/gun/ballistic/revolver/shiptest_service/Initialize(mapload, spawn_without_magazine = FALSE)
	use_shiptest_empty_feed(spawn_without_magazine)
	. = ..()
	install_shiptest_manual_handling()
	if(shiptest_single_action)
		add_item_action(/datum/action/item_action/shiptest_cock_hammer)

/obj/item/gun/ballistic/revolver/shiptest_service/give_gun_safeties()
	AddComponent(/datum/component/gun_safety/shiptest, TRUE)

/obj/item/gun/ballistic/revolver/shiptest_service/attack_self(mob/living/user)
	return SEND_SIGNAL(src, COMSIG_ITEM_ATTACK_SELF, user) & COMPONENT_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/revolver/shiptest_service/attack_self_secondary(mob/user, modifiers)
	unload_ammo(user)
	shiptest_hammer_cocked = FALSE
	update_appearance()
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/revolver/shiptest_service/proc/cock_shiptest_hammer(mob/user)
	if(!user.is_holding(src) || shiptest_hammer_cocked)
		return FALSE
	chamber_round()
	shiptest_hammer_cocked = TRUE
	playsound(src, rack_sound, rack_sound_volume, rack_sound_vary)
	update_appearance()
	return TRUE

/obj/item/gun/ballistic/revolver/shiptest_service/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(!shiptest_manual_fire_allowed(user))
		return NONE
	if(shiptest_single_action && !shiptest_hammer_cocked)
		balloon_alert(user, "cock the hammer!")
		return NONE
	. = ..()

/obj/item/gun/ballistic/revolver/shiptest_service/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	record_shiptest_manual_shot()
	shiptest_hammer_cocked = FALSE
	return ..()

/obj/item/gun/ballistic/revolver/shiptest_service/shoot_with_empty_chamber(mob/living/user)
	shiptest_hammer_cocked = FALSE
	return ..()

/obj/item/gun/ballistic/revolver/shiptest_service/handle_chamber(empty_chamber = TRUE, from_firing = TRUE, chamber_next_round = TRUE)
	if(shiptest_single_action && from_firing)
		return
	return ..()

/obj/item/gun/ballistic/revolver/shiptest_service/update_overlays()
	. = ..()
	if(shiptest_single_action)
		var/hammer_overlay = "[icon_state]_hammer_[shiptest_hammer_cocked ? "down" : "up"]"
		if(icon_exists(icon, hammer_overlay))
			. += hammer_overlay

/datum/action/item_action/shiptest_cock_hammer
	name = "Cock Hammer"
	desc = "Advance the cylinder and cock the hammer."

/datum/action/item_action/shiptest_cock_hammer/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/revolver/shiptest_service/gun = target
	return gun.cock_shiptest_hammer(owner)

/obj/item/gun/ballistic/rifle/shiptest_manual
	shiptest_controls = TRUE
	abstract_type = /obj/item/gun/ballistic/rifle/shiptest_manual
	min_recoil = 0
	show_bolt_icon = FALSE

/obj/item/gun/ballistic/rifle/shiptest_manual/Initialize(mapload, spawn_without_magazine = FALSE)
	use_shiptest_empty_feed(spawn_without_magazine)
	. = ..()
	install_shiptest_manual_handling()

/obj/item/gun/ballistic/rifle/shiptest_manual/give_gun_safeties()
	AddComponent(/datum/component/gun_safety/shiptest, TRUE)

/obj/item/gun/ballistic/rifle/shiptest_manual/attack_self(mob/living/user)
	return SEND_SIGNAL(src, COMSIG_ITEM_ATTACK_SELF, user) & COMPONENT_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/rifle/shiptest_manual/attack_self_secondary(mob/user, modifiers)
	if(recent_rack <= world.time)
		recent_rack = world.time + rack_delay
		rack(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/rifle/shiptest_manual/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(shiptest_manual_fire_allowed(user))
		return ..()

/obj/item/gun/ballistic/rifle/shiptest_manual/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	record_shiptest_manual_shot()
	return ..()

/obj/item/gun/ballistic/rifle/shiptest_manual/update_icon_state()
	. = ..()
	if(sawn_off && icon_exists(icon, "[base_icon_state]_sawn"))
		icon_state = "[base_icon_state]_sawn"

/obj/item/gun/ballistic/shotgun/shiptest_pump
	shiptest_controls = TRUE
	abstract_type = /obj/item/gun/ballistic/shotgun/shiptest_pump
	min_recoil = 0

/obj/item/gun/ballistic/shotgun/shiptest_pump/Initialize(mapload, spawn_without_magazine = FALSE)
	use_shiptest_empty_feed(spawn_without_magazine)
	. = ..()
	install_shiptest_manual_handling()

/obj/item/gun/ballistic/shotgun/shiptest_pump/give_gun_safeties()
	AddComponent(/datum/component/gun_safety/shiptest, TRUE)

/obj/item/gun/ballistic/shotgun/shiptest_pump/attack_self(mob/living/user)
	return SEND_SIGNAL(src, COMSIG_ITEM_ATTACK_SELF, user) & COMPONENT_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/shotgun/shiptest_pump/attack_self_secondary(mob/user, modifiers)
	if(recent_rack <= world.time)
		recent_rack = world.time + rack_delay
		if(bolt_locked && bolt_type == BOLT_TYPE_LOCKING)
			drop_bolt(user)
		else
			rack(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/shotgun/shiptest_pump/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(shiptest_manual_fire_allowed(user))
		return ..()

/obj/item/gun/ballistic/shotgun/shiptest_pump/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	record_shiptest_manual_shot()
	return ..()

/obj/item/gun/ballistic/shotgun/shiptest_pump/handle_chamber(empty_chamber = TRUE, from_firing = TRUE, chamber_next_round = TRUE)
	if(from_firing && semi_auto && chamber_next_round)
		var/datum/component/shiptest_gun_condition/condition = GetComponent(/datum/component/shiptest_gun_condition)
		chamber_next_round = !condition.try_jam()
	return ..(empty_chamber, from_firing, chamber_next_round)

/obj/item/gun/ballistic/shotgun/shiptest_pump/update_icon_state()
	. = ..()
	if(sawn_off && icon_exists(icon, "[base_icon_state]_sawn"))
		icon_state = "[base_icon_state]_sawn"

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break
	shiptest_controls = TRUE
	abstract_type = /obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break
	min_recoil = 0
	var/shiptest_break_open_art = FALSE

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/Initialize(mapload, spawn_without_magazine = FALSE)
	base_icon_state = initial(icon_state)
	use_shiptest_empty_feed(spawn_without_magazine)
	. = ..()
	install_shiptest_manual_handling()

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/setup_reskins()
	return

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/give_gun_safeties()
	AddComponent(/datum/component/gun_safety/shiptest, TRUE)

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/attack_self(mob/living/user)
	return SEND_SIGNAL(src, COMSIG_ITEM_ATTACK_SELF, user) & COMPONENT_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/attack_self_secondary(mob/user, modifiers)
	if(bolt_locked)
		bolt_locked = FALSE
		if(!chambered)
			chamber_round()
		playsound(src, bolt_drop_sound, bolt_drop_sound_volume, FALSE)
	else
		bolt_locked = TRUE
		if(chambered)
			var/obj/item/ammo_casing/ejected_round = chambered
			ejected_round.forceMove(drop_location())
			ejected_round.bounce_away(FALSE, NONE)
		unload_ammo(user, forced = TRUE)
		playsound(src, rack_sound, rack_sound_volume, rack_sound_vary)
	balloon_alert(user, bolt_locked ? "action open" : "action closed")
	update_appearance()
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!bolt_locked && (isammocasing(tool) || istype(tool, /obj/item/ammo_box)))
		balloon_alert(user, "open the action first!")
		return ITEM_INTERACT_BLOCKING
	return ..()

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/can_shoot()
	return !bolt_locked && ..()

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(!bolt_locked && shiptest_manual_fire_allowed(user))
		return ..()

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	record_shiptest_manual_shot()
	return ..()

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/update_icon_state()
	. = ..()
	var/state = "[base_icon_state][sawn_off ? "_sawn" : ""][bolt_locked && shiptest_break_open_art ? "_open" : ""]"
	if(icon_exists(icon, state))
		icon_state = state

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/burst_select()
	if(firing_burst || shiptest_burst_size < 2)
		return
	. = ..()
	burst_size = burst_fire_selection ? shiptest_burst_size : 1
	fire_delay = burst_fire_selection ? shiptest_burst_cooldown : initial(fire_delay)
