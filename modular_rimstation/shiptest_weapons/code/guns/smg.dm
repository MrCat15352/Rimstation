/obj/item/gun/ballistic/automatic/shiptest_smg
	shiptest_controls = TRUE
	abstract_type = /obj/item/gun/ballistic/automatic/shiptest_smg
	desc_controls = "Use in hand to grip with two hands. Right-click in hand to cycle the bolt."
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	weapon_weight = WEAPON_LIGHT
	bolt_type = BOLT_TYPE_LOCKING
	show_bolt_icon = FALSE
	burst_size = 1
	burst_fire_selection = FALSE
	actions_types = list(/datum/action/item_action/shiptest_toggle_automatic)
	fire_delay = 0.1 SECONDS
	spread = 10
	recoil = 4
	min_recoil = 0
	recoil_backtime_multiplier = 1
	vary_fire_sound = FALSE
	click_on_low_ammo = FALSE
	light_range = 1
	var/starts_automatic = FALSE
	/// Manually pulling a CLIP bolt locks it open until the release is used.
	var/manual_bolt_hold_open = FALSE
	var/aim_zoom_tiles = 2
	var/scope_component_type = /datum/component/scope/shiptest_smg
	var/wield_delay = 0.5 SECONDS
	var/wielded_spread = 6
	var/wielded_recoil = 0
	var/grip_slowdown = 0.3
	var/wield_timer
	var/wear_rate = 1
	var/wear_minor_threshold = 360
	var/wear_major_threshold = 700
	var/wear_maximum = 900
	var/datum/component/automatic_fire/autofire
	/// Prefix for the matching folded and deployed factory stock overlays.
	var/stock_art
	var/icon/stock_icon_override
	var/stock_x = 0
	var/stock_y = 0
	var/stock_extended = FALSE
	var/requires_field_grip = FALSE
	var/has_field_bipod = FALSE
	var/field_folded_overlay
	var/field_deployed_overlay
	var/has_field_bipod_hand_art = FALSE
	var/mob/living/bipod_user
	var/bipod_spread_adjustment = -5
	var/bipod_recoil_adjustment = -1
	var/field_magazine_overlay = FALSE
	var/field_magazine_capacity_overlay = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/Initialize(mapload, spawn_without_magazine = FALSE)
	use_shiptest_empty_feed(spawn_without_magazine)
	. = ..()
	AddComponent(/datum/component/shiptest_gun_condition, wear_rate = wear_rate, minor_threshold = wear_minor_threshold, major_threshold = wear_major_threshold, maximum = wear_maximum)
	AddComponent(/datum/component/two_handed)
	AddComponent(scope_component_type, range_modifier = aim_zoom_tiles / 7.5, zoom_method = ZOOM_METHOD_ITEM_ACTION, item_action_type = /datum/action/item_action/shiptest_pistol_aim)
	RegisterSignal(src, COMSIG_TWOHANDED_WIELD, PROC_REF(start_grip))
	RegisterSignal(src, COMSIG_TWOHANDED_UNWIELD, PROC_REF(end_grip))
	if(starts_automatic)
		set_automatic(TRUE)
	if(stock_art)
		add_item_action(/datum/action/item_action/shiptest_fold_stock)
	if(has_field_bipod)
		add_item_action(/datum/action/item_action/shiptest_toggle_bipod)

/obj/item/gun/ballistic/automatic/shiptest_smg/Destroy()
	fold_field_bipod(refresh = FALSE)
	if(wield_timer)
		deltimer(wield_timer)
	if(HAS_TRAIT(src, TRAIT_WIELDED) && ismob(loc))
		var/mob/holder = loc
		holder.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_smg_grip)
	QDEL_NULL(autofire)
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/give_gun_safeties()
	AddComponent(/datum/component/gun_safety/shiptest, TRUE)

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/set_automatic(enabled)
	if(enabled)
		autofire = AddComponent(/datum/component/automatic_fire, autofire_shot_delay = fire_delay)
	else
		QDEL_NULL(autofire)
	refresh_shiptest_rate()

/obj/item/gun/ballistic/automatic/shiptest_smg/attack_self(mob/living/user)
	return SEND_SIGNAL(src, COMSIG_ITEM_ATTACK_SELF, user) & COMPONENT_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/automatic/shiptest_smg/attack_self_secondary(mob/user, modifiers)
	if(bolt_locked && bolt_type != BOLT_TYPE_OPEN)
		drop_bolt(user)
	else if(recent_rack <= world.time)
		recent_rack = world.time + rack_delay
		rack(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/automatic/shiptest_smg/rack(mob/user)
	if(manual_bolt_hold_open)
		handle_chamber(empty_chamber = FALSE, from_firing = FALSE, chamber_next_round = FALSE)
		bolt_locked = TRUE
		playsound(src, lock_back_sound, lock_back_sound_volume, lock_back_sound_vary)
		if(user)
			balloon_alert(user, "bolt locked back")
		update_appearance()
		return
	. = ..()
	if(bolt_type == BOLT_TYPE_OPEN && !bolt_locked && !chambered)
		chamber_round()

/obj/item/gun/ballistic/automatic/shiptest_smg/chamber_round(spin_cylinder, replace_new_round)
	return ..(spin_cylinder, FALSE)

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/can_accept_magazine(obj/item/ammo_box/magazine/new_magazine)
	return istype(new_magazine, accepted_magazine_type)

/obj/item/gun/ballistic/automatic/shiptest_smg/insert_magazine(mob/user, obj/item/ammo_box/magazine/AM, display_message = TRUE)
	if(!can_accept_magazine(AM))
		balloon_alert(user, "[AM.name] doesn't fit!")
		return FALSE
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/eject_magazine(mob/user, display_message = TRUE, obj/item/ammo_box/magazine/tac_load = null)
	if(!tac_load)
		return ..()
	if(!can_accept_magazine(tac_load))
		balloon_alert(user, "[tac_load.name] doesn't fit!")
		return FALSE
	..(user, display_message, null)
	if(!do_after(user, 1 SECONDS, target = src, show_progress = FALSE))
		balloon_alert(user, "reload interrupted!")
		return FALSE
	if(magazine || !user.is_holding(tac_load))
		return FALSE
	return insert_magazine(user, tac_load, display_message = FALSE)

/obj/item/gun/ballistic/automatic/shiptest_smg/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	var/datum/component/shiptest_gun_condition/condition = GetComponent(/datum/component/shiptest_gun_condition)
	condition.record_shot()
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(requires_field_grip && !HAS_TRAIT(src, TRAIT_WIELDED))
		balloon_alert(user, "requires both hands!")
		return NONE
	if(bipod_user && !has_bipod_support(bipod_user))
		fold_field_bipod()
	var/datum/component/gun_safety/safety = GetComponent(/datum/component/gun_safety/shiptest)
	if(safety?.safety_currently_on)
		return NONE
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/handle_chamber(empty_chamber = TRUE, from_firing = TRUE, chamber_next_round = TRUE)
	if(from_firing && chamber_next_round)
		var/datum/component/shiptest_gun_condition/condition = GetComponent(/datum/component/shiptest_gun_condition)
		chamber_next_round = !condition.try_jam()
	return ..(empty_chamber, from_firing, chamber_next_round)

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/start_grip(datum/source, mob/user)
	SIGNAL_HANDLER
	user.add_or_update_variable_movespeed_modifier(/datum/movespeed_modifier/shiptest_smg_grip, multiplicative_slowdown = grip_slowdown)
	// The wield signal arrives before the two-handed component adds the wielded trait.
	wield_timer = addtimer(CALLBACK(src, PROC_REF(stabilize_grip)), max(wield_delay, world.tick_lag), TIMER_STOPPABLE)

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/end_grip(datum/source, mob/user)
	SIGNAL_HANDLER
	fold_field_bipod()
	user.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_smg_grip)
	if(wield_timer)
		deltimer(wield_timer)
		wield_timer = null
	spread = initial(spread)
	recoil = initial(recoil)

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/stabilize_grip()
	wield_timer = null
	if(HAS_TRAIT(src, TRAIT_WIELDED))
		spread = wielded_spread
		recoil = wielded_recoil

/datum/movespeed_modifier/shiptest_smg_grip
	variable = TRUE
	multiplicative_slowdown = 0.3

/datum/movespeed_modifier/shiptest_smg_aim
	multiplicative_slowdown = 0.2

/datum/component/scope/shiptest_smg
	parent_type = /datum/component/scope/shiptest_pistol
	aim_movespeed_modifier = /datum/movespeed_modifier/shiptest_smg_aim

/datum/component/scope/shiptest_smg/can_aim(mob/user)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/smg = parent
	return user.get_active_held_item() == smg && HAS_TRAIT(smg, TRAIT_WIELDED) && !smg.wield_timer

/datum/component/scope/shiptest_smg/on_gun_fire(obj/item/gun/source, mob/living/user, atom/target, flag, params)
	// The automatic fire component sends a separate trigger check before resolving its target.
	if(!target)
		return NONE
	return ..()

/datum/action/item_action/shiptest_toggle_automatic
	parent_type = /datum/action/item_action/shiptest_rate
	name = "Toggle Fire Mode"
	desc = "Switch between single shots and automatic fire."

/datum/action/item_action/shiptest_toggle_automatic/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/smg = target
	if(owner.get_active_held_item() != smg || smg.firing_burst)
		return FALSE
	smg.set_automatic(!smg.autofire)
	smg.balloon_alert(owner, smg.autofire ? "switched to automatic" : "switched to semi-automatic")
	playsound(smg, smg.burst_select_sound, 50, TRUE)
	return TRUE
