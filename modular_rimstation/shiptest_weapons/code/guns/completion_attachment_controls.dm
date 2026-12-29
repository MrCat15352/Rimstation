/obj/item/shiptest_underbarrel
	abstract_type = /obj/item/shiptest_underbarrel
	desc_controls = "Use on a compatible Shiptest rifle to mount it, then use the rifle's secondary trigger to fire."
	icon = 'icons/obj/weapons/guns/ballistic.dmi'
	icon_state = "riotgun"
	w_class = WEIGHT_CLASS_SMALL
	var/module_weapon_type
	var/obj/item/gun/module_weapon
	var/obj/item/gun/mounted_rifle
	var/heat_damage = 0

/obj/item/shiptest_underbarrel/Initialize(mapload)
	. = ..()
	RegisterSignal(src, COMSIG_ITEM_INTERACTING_WITH_ATOM, PROC_REF(attempt_mount))
	if(module_weapon_type)
		module_weapon = new module_weapon_type(src)
		update_socket_owner()

/obj/item/shiptest_underbarrel/Destroy()
	QDEL_NULL(module_weapon)
	mounted_rifle = null
	return ..()

/obj/item/shiptest_underbarrel/proc/update_socket_owner()
	var/datum/component/shiptest_cell_socket/socket = module_weapon?.GetComponent(/datum/component/shiptest_cell_socket)
	if(socket)
		socket.handling_gun = mounted_rifle || src

/obj/item/shiptest_underbarrel/proc/attempt_mount(datum/source, mob/living/user, atom/receiver, list/modifiers)
	SIGNAL_HANDLER
	var/static/list/allowed_rifles = typecacheof(list(/obj/item/gun/ballistic/automatic/shiptest_smg, /obj/item/gun/energy/shiptest))
	var/obj/item/gun/rifle = receiver
	if(!is_type_in_typecache(rifle, allowed_rifles) || rifle.w_class < WEIGHT_CLASS_BULKY)
		return NONE
	if(rifle.rim_build)
		rifle.balloon_alert(user, "нет крепления для модуля!")
		return ITEM_INTERACT_BLOCKING
	var/obj/item/gun/ballistic/automatic/shiptest_hydra/hydra = rifle
	var/datum/component/seclite_attachable/rail_light = rifle.GetComponent(/datum/component/seclite_attachable)
	if(mounted_rifle || rifle.GetComponent(/datum/component/shiptest_underbarrel_rail) || (istype(hydra) && (hydra.rail_launcher || rail_light?.light)))
		balloon_alert(user, "rail occupied!")
		return ITEM_INTERACT_BLOCKING
	if(!user.is_holding(rifle) || !user.transferItemToLoc(src, rifle))
		return ITEM_INTERACT_BLOCKING
	mounted_rifle = rifle
	update_socket_owner()
	var/datum/component/shiptest_underbarrel_rail/rail = rifle.AddComponent(/datum/component/shiptest_underbarrel_rail, src)
	// Slot filtering can resolve the rail only after AddComponent has returned.
	if(rail.cell_action)
		rifle.grant_action_to_bearer(rail.cell_action)
	rifle.update_appearance(UPDATE_OVERLAYS)
	balloon_alert(user, "module mounted")
	return ITEM_INTERACT_SUCCESS

/obj/item/shiptest_underbarrel/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!module_weapon)
		return ..()
	if(isammocasing(tool) || istype(tool, /obj/item/ammo_box) || isgrenade(tool) || istype(tool, /obj/item/stock_parts/power_store/cell/shiptest))
		return module_weapon.item_interaction(user, tool, modifiers)
	return ..()

/obj/item/shiptest_underbarrel/examine(mob/user)
	. = ..()
	if(module_weapon)
		. += module_weapon.examine(user)

/obj/item/shiptest_underbarrel/proc/secondary_action(mob/living/user)
	if(istype(module_weapon, /obj/item/gun/grenadelauncher/shiptest))
		var/obj/item/gun/grenadelauncher/shiptest/launcher = module_weapon
		return launcher.unload_grenade(user)
	if(istype(module_weapon, /obj/item/gun/ballistic))
		var/obj/item/gun/ballistic/ballistic = module_weapon
		ballistic.rack(user)
		return TRUE
	if(istype(module_weapon, /obj/item/gun/energy))
		var/obj/item/gun/energy/beam = module_weapon
		if(length(beam.ammo_type) > 1)
			beam.select_fire(user)
			return TRUE
	return FALSE

/obj/item/shiptest_underbarrel/proc/remove_cell(mob/living/user)
	var/datum/component/shiptest_cell_socket/socket = module_weapon?.GetComponent(/datum/component/shiptest_cell_socket)
	return socket?.eject_battery(user)

/obj/item/shiptest_underbarrel/proc/fire_module(atom/target, mob/living/user, list/modifiers)
	if(!module_weapon?.try_fire_gun(target, user, list2params(modifiers)))
		return
	if(!heat_damage || !ishuman(user) || HAS_TRAIT(user, TRAIT_RESISTHEAT) || HAS_TRAIT(user, TRAIT_RESISTHEATHANDS))
		return
	var/mob/living/carbon/human/shooter = user
	if(shooter.gloves?.max_heat_protection_temperature > 360)
		return
	var/zone = user.active_hand_index % 2 == 0 ? BODY_ZONE_R_ARM : BODY_ZONE_L_ARM
	var/obj/item/bodypart/affected_arm = shooter.get_bodypart(zone)
	if(affected_arm?.receive_damage(burn = heat_damage))
		to_chat(shooter, span_danger("The emitter overheats and burns your hand!"))
		shooter.drop_all_held_items()

/datum/component/shiptest_underbarrel_rail
	var/obj/item/shiptest_underbarrel/attachment
	var/datum/action/item_action/shiptest_underbarrel_control/module_action
	var/datum/action/item_action/shiptest_underbarrel_cell/cell_action
	var/datum/action/item_action/shiptest_underbarrel_detach/detach_action

/datum/component/shiptest_underbarrel_rail/Initialize(obj/item/shiptest_underbarrel/installed)
	if(!isgun(parent) || !installed)
		return COMPONENT_INCOMPATIBLE
	attachment = installed
	var/obj/item/gun/rifle = parent
	var/obj/item/gun/energy/beam = installed.module_weapon
	if(!istype(beam) || length(beam.ammo_type) > 1)
		module_action = rifle.add_item_action(/datum/action/item_action/shiptest_underbarrel_control)
	detach_action = rifle.add_item_action(/datum/action/item_action/shiptest_underbarrel_detach)
	if(istype(installed.module_weapon, /obj/item/gun/energy))
		cell_action = rifle.add_item_action(/datum/action/item_action/shiptest_underbarrel_cell)
	RegisterSignal(rifle, COMSIG_ATOM_EXITED, PROC_REF(on_attachment_exit))
	RegisterSignal(rifle, COMSIG_ATOM_ITEM_INTERACTION_SECONDARY, PROC_REF(load_module))
	RegisterSignals(rifle, list(COMSIG_ITEM_INTERACTING_WITH_ATOM_SECONDARY, COMSIG_RANGED_ITEM_INTERACTING_WITH_ATOM_SECONDARY), PROC_REF(on_secondary_fire))
	RegisterSignal(rifle, COMSIG_ATOM_UPDATE_OVERLAYS, PROC_REF(add_module_overlay))

/datum/component/shiptest_underbarrel_rail/Destroy()
	var/obj/item/gun/rifle = parent
	if(!QDELETED(rifle))
		UnregisterSignal(rifle, COMSIG_ATOM_UPDATE_OVERLAYS)
		if(module_action)
			rifle.remove_item_action(module_action)
		rifle.remove_item_action(detach_action)
		if(cell_action)
			rifle.remove_item_action(cell_action)
		rifle.update_appearance(UPDATE_OVERLAYS)
	if(!QDELETED(attachment))
		attachment.mounted_rifle = null
		attachment.update_socket_owner()
	attachment = null
	return ..()

/datum/component/shiptest_underbarrel_rail/proc/on_attachment_exit(datum/source, atom/movable/moving, direction)
	SIGNAL_HANDLER
	if(moving == attachment)
		qdel(src)

/datum/component/shiptest_underbarrel_rail/proc/load_module(datum/source, mob/living/user, obj/item/tool, list/modifiers)
	SIGNAL_HANDLER
	if(!user.is_holding(parent))
		return NONE
	return attachment.item_interaction(user, tool, modifiers)

/datum/component/shiptest_underbarrel_rail/proc/add_module_overlay(datum/source, list/overlays)
	SIGNAL_HANDLER
	var/state = "[attachment.icon_state]-attached"
	if(!icon_exists(attachment.icon, state))
		state = attachment.icon_state
	var/mutable_appearance/module_icon = mutable_appearance(attachment.icon, state)
	var/obj/item/gun/rifle = parent
	rifle.position_shiptest_module(module_icon, "rail", 1, 4)
	overlays += module_icon

/datum/component/shiptest_underbarrel_rail/proc/on_secondary_fire(datum/source, mob/living/user, atom/target, list/modifiers)
	SIGNAL_HANDLER
	var/obj/item/gun/rifle = parent
	if(!user.is_holding(rifle) || QDELETED(target))
		return NONE
	var/params = list2params(modifiers)
	if(SEND_SIGNAL(rifle, COMSIG_GUN_TRY_FIRE, user, target, user.Adjacent(target), params) & COMPONENT_CANCEL_GUN_FIRE)
		return ITEM_INTERACT_BLOCKING
	if(!rifle.can_trigger_gun(user))
		return ITEM_INTERACT_BLOCKING
	INVOKE_ASYNC(attachment, TYPE_PROC_REF(/obj/item/shiptest_underbarrel, fire_module), target, user, modifiers)
	return ITEM_INTERACT_BLOCKING

/datum/action/item_action/shiptest_underbarrel_control
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "mod"
	name = "Operate Underbarrel Module"
	desc = "Cycle a ballistic module, unload a grenade or flare, change the energy mode, or drain its fuel tank."

/datum/action/item_action/shiptest_underbarrel_control/do_effect(trigger_flags)
	var/datum/component/shiptest_underbarrel_rail/rail = target.GetComponent(/datum/component/shiptest_underbarrel_rail)
	return owner.is_holding(target) && rail?.attachment.secondary_action(owner)

/datum/action/item_action/shiptest_underbarrel_cell
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "cell"
	name = "Remove Underbarrel Cell"
	desc = "Eject the module's installed power cell."

/datum/action/item_action/shiptest_underbarrel_cell/do_effect(trigger_flags)
	var/datum/component/shiptest_underbarrel_rail/rail = target.GetComponent(/datum/component/shiptest_underbarrel_rail)
	return owner.is_holding(target) && rail?.attachment.remove_cell(owner)

/datum/action/item_action/shiptest_underbarrel_detach
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "detach"
	name = "Detach Underbarrel Module"
	desc = "Unclip the module from the weapon."

/datum/action/item_action/shiptest_underbarrel_detach/do_effect(trigger_flags)
	var/datum/component/shiptest_underbarrel_rail/rail = target.GetComponent(/datum/component/shiptest_underbarrel_rail)
	if(!owner.is_holding(target) || !rail?.attachment)
		return FALSE
	var/obj/item/shiptest_underbarrel/removing = rail.attachment
	var/obj/item/gun/rifle = target
	// Exited deletes this action and clears its owner synchronously.
	var/mob/holder = owner
	removing.forceMove(rifle.drop_location())
	holder.put_in_hands(removing)
	return TRUE

/obj/item/shiptest_underbarrel/flare
	var/obj/item/flashlight/flare/loaded_flare

/obj/item/shiptest_underbarrel/flare/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	var/obj/item/flashlight/flare/inserting = tool
	if(!istype(inserting))
		return ..()
	if(loaded_flare || inserting.light_on || !inserting.fuel || !user.transferItemToLoc(inserting, src))
		return ITEM_INTERACT_BLOCKING
	loaded_flare = inserting
	balloon_alert(user, "flare loaded")
	return ITEM_INTERACT_SUCCESS

/obj/item/shiptest_underbarrel/flare/Exited(atom/movable/gone, direction)
	. = ..()
	if(loaded_flare == gone)
		loaded_flare = null

/obj/item/shiptest_underbarrel/flare/secondary_action(mob/living/user)
	if(!loaded_flare)
		return FALSE
	var/obj/item/flashlight/flare/flare = loaded_flare
	flare.forceMove(drop_location())
	user.put_in_hands(flare)
	return TRUE

/obj/item/shiptest_underbarrel/flare/fire_module(atom/target, mob/living/user, list/modifiers)
	if(!loaded_flare)
		return
	var/obj/item/flashlight/flare/flare = loaded_flare
	flare.ignition(user)
	if(!flare.light_on)
		return
	flare.forceMove(get_turf(user))
	flare.throw_at(target, 30, 2, user)
	playsound(src, 'sound/items/weapons/gun/general/rocket_launch.ogg', 100, TRUE)

/obj/item/shiptest_underbarrel/flamethrower
	COOLDOWN_DECLARE(next_spray)

/obj/item/shiptest_underbarrel/flamethrower/Initialize(mapload)
	. = ..()
	create_reagents(20)

/obj/item/shiptest_underbarrel/flamethrower/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!tool.is_drainable() || !tool.reagents?.has_reagent(/datum/reagent/fuel))
		return ..()
	if(reagents.total_volume >= reagents.maximum_volume)
		return ITEM_INTERACT_BLOCKING
	var/amount = min(20 - reagents.total_volume, tool.reagents.get_reagent_amount(/datum/reagent/fuel))
	tool.reagents.remove_reagent(/datum/reagent/fuel, amount)
	reagents.add_reagent(/datum/reagent/fuel, amount)
	balloon_alert(user, "fuel transferred")
	return ITEM_INTERACT_SUCCESS

/obj/item/shiptest_underbarrel/flamethrower/examine(mob/user)
	. = ..()
	. += span_notice("[reagents.total_volume]/20 units of welding fuel.")

/obj/item/shiptest_underbarrel/flamethrower/secondary_action(mob/living/user)
	reagents.clear_reagents()
	balloon_alert(user, "fuel tank drained")
	return TRUE

/obj/item/shiptest_underbarrel/flamethrower/fire_module(atom/target, mob/living/user, list/modifiers)
	if(!COOLDOWN_FINISHED(src, next_spray))
		return
	if(!reagents.has_reagent(/datum/reagent/fuel, amount = 10))
		balloon_alert(user, "out of fuel!")
		return
	var/turf/origin = get_turf(user)
	var/turf/destination = get_turf(target)
	if(!origin || !destination || origin.z != destination.z)
		return
	reagents.remove_reagent(/datum/reagent/fuel, 10)
	COOLDOWN_START(src, next_spray, 1 SECONDS)
	var/obj/projectile/shiptest_flame_trace/spray = new(origin)
	spray.firer = user
	spray.fired_from = mounted_rifle
	spray.aim_projectile(target, origin)
	spray.fire()
	log_combat(user, target, "fired the underbarrel flamethrower at", src)
