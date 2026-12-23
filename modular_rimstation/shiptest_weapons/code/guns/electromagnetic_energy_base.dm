/obj/item/gun/energy/shiptest
	shiptest_controls = TRUE
	abstract_type = /obj/item/gun/energy/shiptest
	desc_controls = "Use in hand to grip with two hands. Right-click in hand to switch ammunition modes."
	vary_fire_sound = FALSE
	automatic_charge_overlays = FALSE
	min_recoil = 0
	var/list/shiptest_compatible_cells
	var/shiptest_fixed_cell = FALSE
	var/shiptest_no_cell = FALSE
	var/shiptest_charge_display = TRUE
	var/shiptest_select_automatic = FALSE
	var/shiptest_start_automatic = FALSE
	var/shiptest_select_burst = FALSE
	var/shiptest_start_burst = FALSE
	var/shiptest_burst_rounds = 1
	var/datum/component/automatic_fire/shiptest_autofire
	var/shiptest_wield_required = FALSE
	var/shiptest_dynamic_hand = FALSE
	var/shiptest_dynamic_worn = FALSE
	var/shiptest_wielded_spread = 0
	var/shiptest_wielded_recoil = 0
	var/shiptest_wield_delay = 0.3 SECONDS
	var/shiptest_grip_slowdown = 0.15
	var/shiptest_zoom = 2
	var/shiptest_wield_timer

/obj/item/gun/energy/shiptest/Initialize(mapload, spawn_without_cell = FALSE)
	if(spawn_without_cell && shiptest_fixed_cell)
		dead_cell = TRUE
	. = ..()
	if(shiptest_no_cell || (spawn_without_cell && !shiptest_fixed_cell))
		chambered = null
		QDEL_NULL(cell)
		update_appearance()
	else if(dead_cell && cell)
		cell.use(cell.charge, force = TRUE)
		chambered = null
		update_appearance()
	AddComponent(/datum/component/shiptest_cell_socket, cell, shiptest_compatible_cells, replacement_delay = 1.2 SECONDS, fixed_battery = shiptest_fixed_cell)
	AddComponent(/datum/component/two_handed)
	AddComponent(/datum/component/scope/shiptest_energy, range_modifier = shiptest_zoom / 7.5, zoom_method = ZOOM_METHOD_ITEM_ACTION, item_action_type = /datum/action/item_action/shiptest_pistol_aim)
	RegisterSignal(src, COMSIG_TWOHANDED_WIELD, PROC_REF(wield_shiptest_energy))
	RegisterSignal(src, COMSIG_TWOHANDED_UNWIELD, PROC_REF(unwield_shiptest_energy))
	if(!shiptest_fixed_cell)
		add_item_action(/datum/action/item_action/shiptest_remove_cell)
	if(shiptest_select_automatic || shiptest_select_burst)
		add_item_action(/datum/action/item_action/shiptest_energy_rate)
	if(shiptest_start_burst)
		burst_size = shiptest_burst_rounds
	if(shiptest_start_automatic)
		set_shiptest_energy_automatic(TRUE)
	apply_shiptest_energy_cycle()

/obj/item/gun/energy/shiptest/Destroy()
	if(shiptest_wield_timer)
		deltimer(shiptest_wield_timer)
	if(HAS_TRAIT(src, TRAIT_WIELDED) && ismob(loc))
		var/mob/holder = loc
		holder.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_energy_grip)
	QDEL_NULL(shiptest_autofire)
	return ..()

/obj/item/gun/energy/shiptest/give_gun_safeties()
	AddComponent(/datum/component/gun_safety/shiptest, TRUE)

/obj/item/gun/energy/shiptest/attack_self(mob/living/user)
	return SEND_SIGNAL(src, COMSIG_ITEM_ATTACK_SELF, user) & COMPONENT_CANCEL_ATTACK_CHAIN

/obj/item/gun/energy/shiptest/attack_self_secondary(mob/user, modifiers)
	if(can_select && length(ammo_type) > 1)
		select_fire(user)
	else if(shiptest_select_burst || shiptest_select_automatic)
		toggle_shiptest_energy_rate(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/energy/shiptest/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/stock_parts/power_store/cell/shiptest))
		var/datum/component/shiptest_cell_socket/socket = GetComponent(/datum/component/shiptest_cell_socket)
		return socket.insert_battery(user, tool)
	return ..()

/obj/item/gun/energy/shiptest/emp_act(severity)
	if(!cell)
		return EMP_PROTECT_CONTENTS
	return ..()

/obj/item/gun/energy/shiptest/process(seconds_per_tick)
	if(!selfcharge || !cell || cell.charge >= cell.maxcharge)
		return
	charge_timer += seconds_per_tick
	if(charge_timer < charge_delay)
		return
	charge_timer = 0
	cell.give(self_charge_amount)
	if(!chambered)
		recharge_newshot(TRUE)
	update_appearance()

/obj/item/gun/energy/shiptest/select_fire(mob/living/user)
	if(firing_burst)
		return
	. = ..()
	apply_shiptest_energy_cycle()

/obj/item/gun/energy/shiptest/proc/apply_shiptest_energy_cycle()
	var/obj/item/ammo_casing/energy/shot = ammo_type[select]
	fire_delay = shot.delay + (burst_size - 1) * burst_delay
	if(shiptest_autofire)
		shiptest_autofire.autofire_shot_delay = max(fire_delay, SSprojectiles.wait)

/obj/item/gun/energy/shiptest/proc/set_shiptest_energy_automatic(enabled)
	if(enabled)
		shiptest_autofire = AddComponent(/datum/component/automatic_fire, autofire_shot_delay = max(fire_delay, SSprojectiles.wait))
	else
		QDEL_NULL(shiptest_autofire)

/obj/item/gun/energy/shiptest/proc/toggle_shiptest_energy_rate(mob/user)
	if(!user.is_holding(src) || firing_burst)
		return FALSE
	if(shiptest_select_automatic)
		set_shiptest_energy_automatic(!shiptest_autofire)
		balloon_alert(user, shiptest_autofire ? "automatic" : "single shot")
	else if(shiptest_select_burst)
		burst_size = burst_size == 1 ? shiptest_burst_rounds : 1
		balloon_alert(user, burst_size > 1 ? "[burst_size]-shot burst" : "single shot")
	else
		return FALSE
	apply_shiptest_energy_cycle()
	refresh_shiptest_rate()
	playsound(src, fire_mode_switch_sound, 50, TRUE)
	return TRUE

/obj/item/gun/energy/shiptest/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	var/datum/component/gun_safety/shiptest/safety = GetComponent(/datum/component/gun_safety/shiptest)
	if(safety?.safety_currently_on || !can_shoot())
		return NONE
	if(shiptest_wield_required && !HAS_TRAIT(src, TRAIT_WIELDED))
		balloon_alert(user, "requires both hands!")
		return NONE
	return ..()

/obj/item/gun/energy/shiptest/update_icon_state()
	. = ..()
	if(!shiptest_dynamic_hand && !shiptest_dynamic_worn)
		return
	var/obj/item/ammo_casing/energy/shot = length(ammo_type) ? ammo_type[select] : null
	var/mode_name = modifystate && istype(shot) ? shot.select_name : ""
	var/ratio = get_charge_ratio()
	if(shiptest_dynamic_hand)
		inhand_icon_state = get_shiptest_energy_sprite(lefthand_file, initial(inhand_icon_state), mode_name, ratio)
	if(shiptest_dynamic_worn)
		worn_icon_state = get_shiptest_energy_sprite(worn_icon, initial(worn_icon_state), mode_name, ratio)

/obj/item/gun/energy/shiptest/proc/get_shiptest_energy_sprite(icon/atlas, default_state, mode_name, ratio)
	for(var/section in ratio to 0 step -1)
		var/state = "[initial(icon_state)][mode_name][section]"
		if(icon_exists(atlas, state))
			return state
	return default_state

/obj/item/gun/energy/shiptest/update_overlays()
	. = ..()
	if(!shiptest_charge_display)
		return
	if(cell && icon_exists(icon, "[icon_state]_cell"))
		. += "[icon_state]_cell"
	var/ratio = get_charge_ratio()
	var/obj/item/ammo_casing/energy/shot = length(ammo_type) ? ammo_type[select] : null
	var/mode_suffix = (modifystate && istype(shot)) ? "_[shot.select_name]" : ""
	if(!ratio || !shaded_charge)
		if(mode_suffix && icon_exists(icon, "[icon_state][mode_suffix]"))
			. += "[icon_state][mode_suffix]"
	if(!ratio)
		if(cell && icon_exists(icon, "[icon_state]_cellempty"))
			. += "[icon_state]_cellempty"
		if(icon_exists(icon, "[icon_state]_empty"))
			. += "[icon_state]_empty"
		return
	var/charge_state = "[icon_state]_charge[shaded_charge ? ratio : ""][mode_suffix]"
	if(!icon_exists(icon, charge_state))
		charge_state = "[icon_state]_charge[shaded_charge ? ratio : ""]"
		if(!icon_exists(icon, charge_state))
			return
	if(shaded_charge)
		. += charge_state
		return
	for(var/section in 0 to (ratio - 1))
		var/mutable_appearance/indicator = mutable_appearance(icon, charge_state)
		indicator.pixel_w = ammo_x_offset * section
		indicator.pixel_z = ammo_y_offset * section
		. += indicator

/obj/item/gun/energy/shiptest/proc/wield_shiptest_energy(datum/source, mob/user)
	SIGNAL_HANDLER
	user.add_or_update_variable_movespeed_modifier(/datum/movespeed_modifier/shiptest_energy_grip, multiplicative_slowdown = shiptest_grip_slowdown)
	if(shiptest_wield_timer)
		deltimer(shiptest_wield_timer)
	shiptest_wield_timer = addtimer(CALLBACK(src, PROC_REF(settle_shiptest_energy)), max(shiptest_wield_delay, world.tick_lag), TIMER_STOPPABLE)

/obj/item/gun/energy/shiptest/proc/unwield_shiptest_energy(datum/source, mob/user)
	SIGNAL_HANDLER
	if(shiptest_wield_timer)
		deltimer(shiptest_wield_timer)
		shiptest_wield_timer = null
	user.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_energy_grip)
	spread = initial(spread)
	recoil = initial(recoil)

/obj/item/gun/energy/shiptest/proc/settle_shiptest_energy()
	shiptest_wield_timer = null
	if(HAS_TRAIT(src, TRAIT_WIELDED))
		spread = shiptest_wielded_spread
		recoil = shiptest_wielded_recoil

/datum/movespeed_modifier/shiptest_energy_grip
	variable = TRUE
	multiplicative_slowdown = 0.15

/datum/component/scope/shiptest_energy
	parent_type = /datum/component/scope/shiptest_pistol

/datum/component/scope/shiptest_energy/can_aim(mob/user)
	var/obj/item/gun/energy/shiptest/gun = parent
	return user.get_active_held_item() == gun && HAS_TRAIT(gun, TRAIT_WIELDED) && !gun.shiptest_wield_timer

/datum/component/scope/shiptest_energy/on_gun_fire(obj/item/gun/source, mob/living/user, atom/target, flag, params)
	if(!target)
		return NONE
	return ..()

/datum/action/item_action/shiptest_energy_ammunition
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "beam1"
	name = "Switch Energy Mode"
	desc = "Select the weapon's next energy mode."

/datum/action/item_action/shiptest_energy_ammunition/do_effect(trigger_flags)
	var/obj/item/gun/energy/gun = target
	if(owner.get_active_held_item() != gun || gun.firing_burst || !gun.can_select || length(gun.ammo_type) < 2)
		return FALSE
	gun.select_fire(owner)
	return TRUE

/datum/action/item_action/shiptest_energy_rate
	parent_type = /datum/action/item_action/shiptest_rate
	name = "Switch Fire Rate"
	desc = "Toggle the alternate firing cadence."

/datum/action/item_action/shiptest_energy_rate/do_effect(trigger_flags)
	var/obj/item/gun/energy/shiptest/gun = target
	return gun.toggle_shiptest_energy_rate(owner)
