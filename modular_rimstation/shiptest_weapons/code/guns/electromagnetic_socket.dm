/obj/item/stock_parts/power_store/cell/shiptest
	abstract_type = /obj/item/stock_parts/power_store/cell/shiptest
	custom_materials = null
	var/charge_overlay_prefix
	var/charge_overlay_steps = 4

/obj/item/stock_parts/power_store/cell/shiptest/update_overlays()
	. = list()
	if(!charge_overlay_prefix || !maxcharge || !charge)
		return
	var/tier = clamp(round(charge / maxcharge * charge_overlay_steps), 1, charge_overlay_steps)
	var/suffix = charge_overlay_steps == 5 ? tier * 20 : tier
	var/state = "[charge_overlay_prefix][suffix]"
	if(icon_exists(icon, state))
		. += state

/datum/component/shiptest_cell_socket
	var/obj/item/stock_parts/power_store/cell/shiptest/battery
	var/list/compatible_cells
	var/replacement_delay
	var/fixed_battery
	/// The player holds this gun when the battery belongs to an embedded assembly.
	var/obj/item/handling_gun

/datum/component/shiptest_cell_socket/Initialize(obj/item/stock_parts/power_store/cell/shiptest/installed, list/compatible, replacement_delay = 0, fixed_battery = FALSE)
	if(!isgun(parent))
		return COMPONENT_INCOMPATIBLE
	compatible_cells = compatible
	src.replacement_delay = replacement_delay
	src.fixed_battery = fixed_battery
	if(installed)
		set_battery(installed)

/datum/component/shiptest_cell_socket/Destroy()
	set_battery(null)
	handling_gun = null
	compatible_cells = null
	return ..()

/datum/component/shiptest_cell_socket/proc/set_battery(obj/item/stock_parts/power_store/cell/shiptest/new_battery)
	if(battery)
		UnregisterSignal(battery, list(COMSIG_MOVABLE_MOVED, COMSIG_QDELETING))
	battery = new_battery
	if(battery)
		RegisterSignal(battery, COMSIG_MOVABLE_MOVED, PROC_REF(check_battery_location))
		RegisterSignal(battery, COMSIG_QDELETING, PROC_REF(clear_battery))
	var/obj/item/gun/gun = parent
	if(QDELETED(gun))
		return
	if(istype(gun, /obj/item/gun/energy))
		var/obj/item/gun/energy/energy_gun = gun
		energy_gun.cell = battery
		energy_gun.chambered = null
		energy_gun.recharge_newshot(TRUE)
		SEND_SIGNAL(energy_gun, COMSIG_UPDATE_AMMO_HUD)
	var/datum/action/item_action/shiptest_remove_cell/action = locate() in gun.actions
	if(action)
		gun.grant_action_to_bearer(action)
	if(isgun(handling_gun) && !QDELETED(handling_gun))
		var/obj/item/gun/host = handling_gun
		for(var/datum/action/item_action/control in host.actions)
			if(istype(control, /datum/action/item_action/shiptest_underbarrel_cell) || istype(control, /datum/action/item_action/shiptest_e40_cell))
				host.grant_action_to_bearer(control)
	gun.update_appearance()

/datum/component/shiptest_cell_socket/proc/check_battery_location()
	SIGNAL_HANDLER
	if(battery.loc != parent)
		set_battery(null)

/datum/component/shiptest_cell_socket/proc/clear_battery()
	SIGNAL_HANDLER
	set_battery(null)

/datum/component/shiptest_cell_socket/proc/eject_battery(mob/user)
	var/obj/item/gun/gun = parent
	var/obj/item/held_gun = handling_gun || gun
	if(fixed_battery || !battery || !user.is_holding(held_gun))
		return FALSE
	var/obj/item/stock_parts/power_store/cell/shiptest/removed = battery
	set_battery(null)
	removed.forceMove(gun.drop_location())
	user.put_in_hands(removed)
	gun.balloon_alert(user, "cell removed")
	return TRUE

/datum/component/shiptest_cell_socket/proc/insert_battery(mob/living/user, obj/item/stock_parts/power_store/cell/shiptest/new_battery)
	var/obj/item/gun/gun = parent
	var/obj/item/held_gun = handling_gun || gun
	if(fixed_battery || !is_type_in_list(new_battery, compatible_cells))
		gun.balloon_alert(user, "cell doesn't fit!")
		return ITEM_INTERACT_BLOCKING
	if(!user.is_holding(held_gun))
		gun.balloon_alert(user, "hold the weapon first!")
		return ITEM_INTERACT_BLOCKING
	var/obj/item/stock_parts/power_store/cell/shiptest/previous = battery
	if(previous && replacement_delay && !do_after(user, replacement_delay, target = held_gun))
		return ITEM_INTERACT_BLOCKING
	if(QDELETED(gun) || battery != previous || !user.is_holding(held_gun) || !user.transferItemToLoc(new_battery, gun))
		return ITEM_INTERACT_BLOCKING
	set_battery(new_battery)
	if(previous)
		previous.forceMove(gun.drop_location())
		user.put_in_hands(previous)
	gun.balloon_alert(user, "cell installed")
	return ITEM_INTERACT_SUCCESS

/datum/action/item_action/shiptest_remove_cell
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "cell"
	name = "Remove Power Cell"
	desc = "Eject the installed weapon cell."

/datum/action/item_action/shiptest_remove_cell/do_effect(trigger_flags)
	var/obj/item/gun/gun = target
	var/datum/component/shiptest_cell_socket/socket = gun.GetComponent(/datum/component/shiptest_cell_socket)
	return socket?.eject_battery(owner)
