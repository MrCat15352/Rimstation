// Keep the normal item action lifecycle, including the owner's incapacitation checks.
/obj/item/gun
	var/shiptest_controls = FALSE
	/// Models with an integral optic. Iron sights keep their existing short Aim action.
	var/shiptest_integrated_scope = FALSE

/obj/item/gun/proc/install_shiptest_sight(component_type, tiles)
	var/action_type = shiptest_integrated_scope ? /datum/action/item_action/weapon_scope : /datum/action/item_action/shiptest_pistol_aim
	AddComponent(component_type, offset_tiles = tiles, zoom_method = ZOOM_METHOD_ITEM_ACTION, item_action_type = action_type)

/obj/item/gun/proc/setup_shiptest_controls()
	action_slots = ITEM_SLOT_HANDS
	RegisterSignal(src, COMSIG_ITEM_EQUIPPED, PROC_REF(on_shiptest_equip))
	RegisterSignal(src, COMSIG_ITEM_DROPPED, PROC_REF(on_shiptest_drop))
	RegisterSignal(src, COMSIG_ITEM_UI_ACTION_SLOT_CHECKED, PROC_REF(check_shiptest_action))
	if(istype(src, /obj/item/gun/ballistic))
		var/obj/item/gun/ballistic/weapon = src
		add_item_action(/datum/action/item_action/shiptest_ammo)
		if(!weapon.internal_magazine && !istype(weapon, /obj/item/gun/ballistic/automatic/pistol/shiptest_disposable))
			add_item_action(/datum/action/item_action/shiptest_eject)
	else if(istype(src, /obj/item/gun/energy))
		add_item_action(/datum/action/item_action/shiptest_ammo/energy)

/obj/item/gun/proc/on_shiptest_equip(datum/source, mob/user, slot)
	SIGNAL_HANDLER
	if(slot & ITEM_SLOT_HANDS)
		RegisterSignal(user, COMSIG_MOB_SWAP_HANDS, PROC_REF(on_shiptest_swap), override = TRUE)
	else
		UnregisterSignal(user, COMSIG_MOB_SWAP_HANDS)

/obj/item/gun/proc/on_shiptest_drop(datum/source, mob/user)
	SIGNAL_HANDLER
	UnregisterSignal(user, COMSIG_MOB_SWAP_HANDS)

/obj/item/gun/proc/on_shiptest_swap(mob/user, obj/item/current, obj/item/previous)
	SIGNAL_HANDLER
	if(src != current && src != previous)
		return
	for(var/datum/action/action as anything in actions)
		if(istype(action, /datum/action/item_action/weapon_sight))
			continue // The scope handles hand changes for all gun families.
		give_item_action(action, user, ITEM_SLOT_HANDS)

/obj/item/gun/proc/check_shiptest_action(datum/source, mob/user, datum/action/action, slot)
	SIGNAL_HANDLER
	if(user.get_active_held_item() != src)
		return COMPONENT_ITEM_ACTION_SLOT_INVALID
	if(istype(action, /datum/action/item_action/shiptest_eject))
		var/obj/item/gun/ballistic/weapon = src
		if(!weapon.magazine || weapon.internal_magazine)
			return COMPONENT_ITEM_ACTION_SLOT_INVALID
	if(istype(action, /datum/action/item_action/shiptest_underbarrel_cell))
		var/datum/component/shiptest_underbarrel_rail/rail = GetComponent(/datum/component/shiptest_underbarrel_rail)
		var/obj/item/gun/energy/module = rail?.attachment?.module_weapon
		if(!module?.cell)
			return COMPONENT_ITEM_ACTION_SLOT_INVALID
	if(istype(action, /datum/action/item_action/shiptest_e40_cell))
		var/obj/item/gun/ballistic/automatic/shiptest_smg/e40/rifle = src
		if(!rifle.laser_head?.cell)
			return COMPONENT_ITEM_ACTION_SLOT_INVALID
	if(istype(action, /datum/action/item_action/shiptest_remove_cell))
		var/datum/component/shiptest_cell_socket/socket = GetComponent(/datum/component/shiptest_cell_socket)
		if(!socket?.battery || socket.fixed_battery)
			return COMPONENT_ITEM_ACTION_SLOT_INVALID
	return NONE

/datum/action/item_action/shiptest_ammo
	name = "Check Ammunition"
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "ammo"

/datum/action/item_action/shiptest_ammo/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/gun = target
	if(owner.get_active_held_item() != gun)
		return FALSE
	var/live = gun.shiptest_live_rounds()
	if(istype(gun, /obj/item/gun/ballistic/automatic/shiptest_smg/e40))
		var/obj/item/gun/ballistic/automatic/shiptest_smg/e40/rifle = gun
		var/power = rifle.laser_head.cell ? "[round(rifle.laser_head.cell.percent())]%" : "no cell"
		gun.balloon_alert(owner, "[live] rounds, [power]")
		return TRUE
	gun.balloon_alert(owner, "[live] live round\s")
	return TRUE

/obj/item/gun/ballistic/proc/shiptest_live_rounds()
	var/live = magazine ? magazine.ammo_count(FALSE) : 0
	if(chambered?.loaded_projectile && (!magazine || !(chambered in magazine.stored_ammo)))
		live++
	return live

/datum/action/item_action/shiptest_ammo/energy
	name = "Check Charge"
	button_icon_state = "charge"

/datum/action/item_action/shiptest_ammo/energy/do_effect(trigger_flags)
	var/obj/item/gun/energy/gun = target
	if(owner.get_active_held_item() != gun)
		return FALSE
	if(istype(gun, /obj/item/gun/energy/minigun))
		var/obj/item/gun/energy/minigun/gatling = gun
		var/obj/item/minigunpack/pack = gatling.ammo_pack
		if(!pack?.battery)
			return FALSE
		gun.balloon_alert(owner, "[round(pack.battery.percent())]% power, [round(100 * pack.overheat / pack.overheat_max)]% heat")
		return TRUE
	var/obj/item/ammo_casing/energy/shot = gun.ammo_type[gun.select]
	if(!gun.cell)
		gun.balloon_alert(owner, "no cell")
	else if(shot?.e_cost > 0)
		gun.balloon_alert(owner, "[round(gun.cell.percent())]% • [round(gun.cell.charge / shot.e_cost)] shots")
	else
		gun.balloon_alert(owner, "[round(gun.cell.percent())]%")
	return TRUE

/obj/item/gun/ballistic/proc/refresh_shiptest_eject()
	var/datum/action/item_action/shiptest_eject/action = locate() in actions
	if(action)
		grant_action_to_bearer(action)

/datum/action/item_action/shiptest_eject
	name = "Eject Magazine"
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "eject"

/datum/action/item_action/shiptest_eject/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/gun = target
	if(owner.get_active_held_item() != gun || !gun.magazine || gun.internal_magazine || gun.firing_burst)
		return FALSE
	gun.eject_magazine(owner)
	return !gun.magazine

// The native selector dispatches through ballistic.ui_action_click and burst_select.
/datum/action/item_action/toggle_firemode/shiptest
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "semi"

/datum/action/item_action/toggle_firemode/shiptest/Grant(mob/grant_to)
	var/obj/item/gun/ballistic/gun = target
	button_icon_state = gun.burst_fire_selection ? "burst" : "semi"
	return ..()

/datum/action/item_action/toggle_firemode/shiptest/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/gun = target
	if(owner.get_active_held_item() != gun || gun.firing_burst)
		return FALSE
	. = ..()
	button_icon_state = gun.burst_fire_selection ? "burst" : "semi"
	build_all_button_icons(UPDATE_BUTTON_ICON)

/datum/action/item_action/shiptest_rate
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "semi"

/datum/action/item_action/shiptest_rate/Grant(mob/grant_to)
	var/obj/item/gun/gun = target
	button_icon_state = gun.shiptest_rate_state()
	return ..()

/obj/item/gun/proc/shiptest_rate_state()
	if(GetComponent(/datum/component/automatic_fire))
		return "auto"
	return burst_size > 1 ? "burst" : "semi"

/obj/item/gun/proc/refresh_shiptest_rate()
	var/datum/action/item_action/shiptest_rate/selector = locate() in actions
	if(!selector)
		return
	var/next_state = shiptest_rate_state()
	if(next_state != selector.button_icon_state)
		selector.button_icon_state = next_state
		selector.build_all_button_icons(UPDATE_BUTTON_ICON)

/datum/action/item_action/shiptest_energy_ammunition/proc/refresh_mode()
	var/obj/item/gun/energy/gun = target
	var/obj/item/ammo_casing/energy/shot = gun.ammo_type[gun.select]
	name = "Switch Energy Mode ([shot.select_name || shot.name])"
	button_icon_state = "beam[gun.select]"
	build_all_button_icons(UPDATE_BUTTON_NAME | UPDATE_BUTTON_ICON)

/datum/action/item_action/toggle_seclight/shiptest
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "light"
