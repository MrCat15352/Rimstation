/obj/item/shiptest_accessory
	abstract_type =/obj/item/shiptest_accessory
	desc_controls = "Apply to a held compatible weapon. The action on that weapon operates the accessory."
	w_class = WEIGHT_CLASS_SMALL
	var/slot_category = "rail"
	var/supported_weapon
	var/obj/item/gun/host_weapon
	var/datum/action/item_action/shiptest_accessory_action/toggle_action
	var/datum/action/item_action/shiptest_accessory_detach/removal_action

/obj/item/shiptest_accessory/Initialize(mapload)
	. = ..()
	RegisterSignal(src, COMSIG_ITEM_INTERACTING_WITH_ATOM, PROC_REF(attempt_attachment))

/obj/item/shiptest_accessory/Destroy()
	disconnect()
	return ..()

/obj/item/shiptest_accessory/proc/can_mount(obj/item/gun/gun, mob/living/user)
	var/static/list/compatible = typecacheof(list(/obj/item/gun/ballistic/automatic/shiptest_smg, /obj/item/gun/energy/shiptest, /obj/item/gun/ballistic/shotgun/shiptest_pump, /obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break))
	return is_type_in_typecache(gun, compatible) && (!supported_weapon || istype(gun, supported_weapon))

/obj/item/shiptest_accessory/proc/attempt_attachment(datum/source, mob/living/user, atom/receiver, list/modifiers)
	SIGNAL_HANDLER
	var/obj/item/gun/gun = receiver
	if(!can_mount(gun, user))
		return NONE
	if(host_weapon || !user.is_holding(gun))
		return ITEM_INTERACT_BLOCKING
	if(gun.rim_build)
		gun.balloon_alert(user, "установка через Alt + ПКМ!")
		return ITEM_INTERACT_BLOCKING
	for(var/obj/item/shiptest_accessory/existing in gun)
		if(existing.slot_category == slot_category)
			balloon_alert(user, "slot occupied!")
			return ITEM_INTERACT_BLOCKING
	if(!user.transferItemToLoc(src, gun))
		return ITEM_INTERACT_BLOCKING
	finish_attachment(gun, user)
	return ITEM_INTERACT_SUCCESS

/// Caller validated the mount and transferred this accessory to the weapon.
/obj/item/shiptest_accessory/proc/finish_attachment(obj/item/gun/gun, mob/living/user)
	host_weapon = gun
	if(needs_control(gun))
		var/datum/action/item_action/shiptest_accessory_action/control = new(gun)
		control.name = "Operate [name]"
		control.accessory = src
		toggle_action = gun.add_item_action(control)
	var/datum/action/item_action/shiptest_accessory_detach/removal = new(gun)
	removal.name = "Remove [name]"
	removal.accessory = src
	removal_action = gun.add_item_action(removal)
	RegisterSignal(gun, COMSIG_ATOM_UPDATE_OVERLAYS, PROC_REF(on_weapon_overlay))
	RegisterSignal(gun, COMSIG_ATOM_EXITED, PROC_REF(on_weapon_exit))
	attached(user)
	gun.update_appearance(UPDATE_OVERLAYS)

/obj/item/shiptest_accessory/proc/on_weapon_exit(datum/source, atom/movable/gone, direction)
	SIGNAL_HANDLER
	if(gone == src)
		disconnect()

/obj/item/shiptest_accessory/proc/disconnect()
	if(!host_weapon)
		return
	var/obj/item/gun/old_host = host_weapon
	UnregisterSignal(old_host, list(COMSIG_ATOM_UPDATE_OVERLAYS, COMSIG_ATOM_EXITED))
	detached()
	host_weapon = null
	// The host disposes of its actions before it destroys its contents.
	// Drop our references even if we can no longer call back into the gun.
	if(!QDELETED(old_host))
		if(toggle_action)
			old_host.remove_item_action(toggle_action)
		old_host.remove_item_action(removal_action)
		old_host.update_appearance(UPDATE_OVERLAYS)
	toggle_action = null
	removal_action = null

/obj/item/shiptest_accessory/proc/on_weapon_overlay(datum/source, list/overlays)
	SIGNAL_HANDLER
	if(host_weapon?.rim_build && istype(src, /obj/item/shiptest_accessory/scope))
		return // The same optic is drawn by the assembly in both sprite sets.
	var/state = attached_state()
	var/mutable_appearance/accessory_icon = mutable_appearance(icon, icon_exists(icon, state) ? state : icon_state)
	switch(slot_category)
		if("optic", "rail")
			if(istype(src, /obj/item/shiptest_accessory/ammo_counter))
				host_weapon.position_shiptest_module(accessory_icon, slot_category, 0, 0)
			else
				host_weapon.position_shiptest_module(accessory_icon, slot_category, 1, 2)
		if("muzzle")
			host_weapon.position_shiptest_module(accessory_icon, slot_category, 1, 4)
		if("feed")
			host_weapon.position_shiptest_module(accessory_icon, slot_category, 10, 0)
	overlays += accessory_icon

/obj/item/shiptest_accessory/proc/attached_state()
	return "[icon_state]-attached"

/obj/item/shiptest_accessory/ammo_counter/attached_state()
	return alarm_enabled ? "ammo_counter-on-attached" : ..()

/obj/item/shiptest_accessory/proc/needs_control(obj/item/gun/gun)
	return TRUE

/obj/item/shiptest_accessory/proc/attached(mob/living/user)
	return

/obj/item/shiptest_accessory/proc/detached()
	return

/obj/item/shiptest_accessory/proc/operate(mob/user)
	return FALSE

/datum/action/item_action/shiptest_accessory_action
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "mod"
	name = "Operate Weapon Accessory"
	var/obj/item/shiptest_accessory/accessory

/datum/action/item_action/shiptest_accessory_action/do_effect(trigger_flags)
	return owner.is_holding(target) && accessory?.operate(owner)

/datum/action/item_action/shiptest_accessory_detach
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "detach"
	name = "Remove Weapon Accessory"
	var/obj/item/shiptest_accessory/accessory

/datum/action/item_action/shiptest_accessory_detach/do_effect(trigger_flags)
	if(!owner.is_holding(target) || !accessory)
		return FALSE
	var/obj/item/gun/gun = target
	var/obj/item/removing = accessory
	// Exited deletes this action and clears its owner synchronously.
	var/mob/holder = owner
	removing.forceMove(gun.drop_location())
	holder.put_in_hands(removing)
	return TRUE

/obj/item/shiptest_accessory/scope
	var/scope_range
	var/original_range
	var/datum/component/scope/scope_component

/obj/item/shiptest_accessory/scope/needs_control(obj/item/gun/gun)
	// The host owns one action, including the two-handed grip and settle checks.
	return FALSE

/obj/item/shiptest_accessory/scope/can_mount(obj/item/gun/gun, mob/living/user)
	return ..() && gun.GetComponent(/datum/component/scope)

/obj/item/shiptest_accessory/scope/attached(mob/living/user)
	scope_component = host_weapon.GetComponent(/datum/component/scope)
	scope_component.stop_zooming()
	original_range = scope_component.offset_tiles
	scope_component.offset_tiles = scope_range
	scope_component.set_action(/datum/action/item_action/weapon_scope)

/obj/item/shiptest_accessory/scope/detached()
	if(QDELETED(scope_component))
		scope_component = null
		return
	scope_component.stop_zooming()
	scope_component.offset_tiles = original_range
	if(!QDELETED(host_weapon))
		scope_component.set_action(scope_component.item_action_type)
	scope_component = null

/obj/item/shiptest_accessory/long_scope
	parent_type =/obj/item/shiptest_accessory/scope

/obj/item/shiptest_accessory/ammo_counter
	var/alarm_enabled = FALSE

/obj/item/shiptest_accessory/ammo_counter/can_mount(obj/item/gun/gun, mob/living/user)
	return istype(gun, /obj/item/gun/ballistic) && ..()

/obj/item/shiptest_accessory/ammo_counter/attack_self(mob/user)
	if(!host_weapon)
		slot_category = slot_category == "optic" ? "rail" : "optic"
		balloon_alert(user, "configured for [slot_category] slot")

/obj/item/shiptest_accessory/ammo_counter/attached(mob/living/user)
	RegisterSignal(host_weapon, COMSIG_ATOM_EXAMINE, PROC_REF(show_count))
	RegisterSignal(host_weapon, COMSIG_GUN_FIRED, PROC_REF(check_remaining_ammo))

/obj/item/shiptest_accessory/ammo_counter/detached()
	UnregisterSignal(host_weapon, list(COMSIG_ATOM_EXAMINE, COMSIG_GUN_FIRED))

/obj/item/shiptest_accessory/ammo_counter/operate(mob/user)
	alarm_enabled = !alarm_enabled
	host_weapon.update_appearance(UPDATE_OVERLAYS)
	var/obj/item/gun/ballistic/gun = host_weapon
	balloon_alert(user, "[gun.shiptest_live_rounds()] rounds, alarm [alarm_enabled ? "on" : "off"]")
	return TRUE

/obj/item/shiptest_accessory/ammo_counter/proc/show_count(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/obj/item/gun/ballistic/gun = source
	examine_list += span_notice("The counter shows [gun.shiptest_live_rounds()] rounds.")

/obj/item/shiptest_accessory/ammo_counter/proc/check_remaining_ammo(datum/source, mob/living/user)
	SIGNAL_HANDLER
	if(alarm_enabled)
		addtimer(CALLBACK(src, PROC_REF(sound_alarm_if_empty), WEAKREF(user)), 1)

/obj/item/shiptest_accessory/ammo_counter/proc/sound_alarm_if_empty(datum/weakref/holder)
	var/obj/item/gun/ballistic/gun = host_weapon
	var/mob/user = holder.resolve()
	if(alarm_enabled && gun && user && !gun.shiptest_live_rounds())
		playsound(user, 'sound/items/weapons/gun/general/empty_alarm.ogg', 35, TRUE)

/obj/item/shiptest_accessory/folding_stock
	var/is_extended = FALSE
	var/original_recoil
	var/original_spread
	var/original_class
	var/uses_factory_control = FALSE

/obj/item/shiptest_accessory/folding_stock/needs_control(obj/item/gun/gun)
	// A matching replacement uses the host's existing stock art and action.
	uses_factory_control = (locate(/datum/action/item_action/shiptest_fold_stock) in gun.actions) || (locate(/datum/action/item_action/shiptest_wasp_stock) in gun.actions) || (locate(/datum/action/item_action/shiptest_gaboon_stock) in gun.actions)
	return !uses_factory_control

/obj/item/shiptest_accessory/folding_stock/attached(mob/living/user)
	if(uses_factory_control)
		return
	original_class = host_weapon.w_class
	if(istype(host_weapon, /obj/item/gun/energy/shiptest))
		var/obj/item/gun/energy/shiptest/energy = host_weapon
		original_recoil = energy.shiptest_wielded_recoil
		original_spread = energy.shiptest_wielded_spread
	else
		original_recoil = host_weapon.recoil
		original_spread = host_weapon.spread

/obj/item/shiptest_accessory/folding_stock/operate(mob/user)
	is_extended = !is_extended
	apply_stock_profile()
	host_weapon.update_appearance()
	balloon_alert(user, is_extended ? "stock unfolded" : "stock folded")
	return TRUE

/obj/item/shiptest_accessory/folding_stock/detached()
	if(QDELETED(host_weapon) || uses_factory_control)
		return
	is_extended = FALSE
	apply_stock_profile()

/obj/item/shiptest_accessory/folding_stock/proc/apply_stock_profile()
	host_weapon.update_weight_class(original_class + is_extended)
	if(istype(host_weapon, /obj/item/gun/energy/shiptest))
		var/obj/item/gun/energy/shiptest/energy = host_weapon
		energy.shiptest_wielded_recoil = max(0, original_recoil - (is_extended ? 2 : 0))
		energy.shiptest_wielded_spread = max(0, original_spread - (is_extended ? 5 : 0))
	else
		host_weapon.recoil = max(0, original_recoil - (is_extended ? 2 : 0))
		host_weapon.spread = max(0, original_spread - (is_extended ? 5 : 0))

/obj/item/shiptest_accessory/folding_stock/on_weapon_overlay(datum/source, list/overlays)
	SIGNAL_HANDLER
	if(uses_factory_control)
		return
	var/state = "[icon_state][is_extended ? "-on" : ""]-attached"
	if(!icon_exists(icon, state))
		return // The SKM folded stock is part of the receiver.
	var/mutable_appearance/stock_icon = mutable_appearance(icon, state)
	if(icon_state == "skm-carbine-stock")
		stock_icon.pixel_w = -6
		stock_icon.pixel_z = 2
	overlays += stock_icon

/obj/item/shiptest_accessory/energy_bayonet
	var/blade_extended = FALSE

/obj/item/shiptest_accessory/energy_bayonet/attack_self(mob/user)
	operate(user)

/obj/item/shiptest_accessory/energy_bayonet/operate(mob/user)
	blade_extended = !blade_extended
	set_light_on(blade_extended)
	force = blade_extended ? 20 : 3
	throwforce = blade_extended ? 15 : 2
	sharpness = blade_extended ? SHARP_POINTY : NONE
	var/state = "[initial(icon_state)][blade_extended ? "-on" : ""]"
	if(icon_exists(icon, state))
		icon_state = state
	host_weapon?.update_appearance()
	return TRUE

/obj/item/shiptest_accessory/energy_bayonet/attached(mob/living/user)
	RegisterSignal(host_weapon, COMSIG_ITEM_PRE_ATTACK, PROC_REF(stab_with_blade))

/obj/item/shiptest_accessory/energy_bayonet/detached()
	UnregisterSignal(host_weapon, COMSIG_ITEM_PRE_ATTACK)

/obj/item/shiptest_accessory/energy_bayonet/proc/stab_with_blade(datum/source, atom/target, mob/living/user, list/modifiers)
	SIGNAL_HANDLER
	if(!blade_extended || !user.combat_mode || !user.Adjacent(target))
		return NONE
	INVOKE_ASYNC(src, TYPE_PROC_REF(/obj/item, melee_attack_chain), user, target, modifiers)
	return COMPONENT_CANCEL_ATTACK_CHAIN

/obj/item/shiptest_accessory/alof
	supported_weapon = /obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/beacon
	var/obj/item/ammo_box/magazine/internal/shot/shiptest_alof/reserve

/obj/item/shiptest_accessory/alof/Initialize(mapload)
	. = ..()
	reserve = new(src)

/obj/item/shiptest_accessory/alof/Destroy()
	QDEL_NULL(reserve)
	return ..()

/obj/item/shiptest_accessory/alof/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(isammocasing(tool) || istype(tool, /obj/item/ammo_box))
		return reserve.item_interaction(user, tool, modifiers)
	return ..()

/obj/item/shiptest_accessory/alof/attached(mob/living/user)
	RegisterSignal(host_weapon, COMSIG_ATOM_ITEM_INTERACTION_SECONDARY, PROC_REF(load_reserve))

/obj/item/shiptest_accessory/alof/detached()
	UnregisterSignal(host_weapon, COMSIG_ATOM_ITEM_INTERACTION_SECONDARY)

/obj/item/shiptest_accessory/alof/proc/load_reserve(datum/source, mob/living/user, obj/item/tool, list/modifiers)
	SIGNAL_HANDLER
	return item_interaction(user, tool, modifiers)

/obj/item/shiptest_accessory/alof/operate(mob/user)
	var/obj/item/gun/ballistic/gun = host_weapon
	if(!gun || !gun.bolt_locked || !reserve.ammo_count())
		return FALSE
	var/obj/item/ammo_casing/cartridge = reserve.get_round()
	if(!gun.magazine.give_round(cartridge))
		return FALSE
	reserve.update_appearance()
	gun.update_appearance()
	return TRUE
