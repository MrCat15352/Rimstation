/obj/item/shiptest_hognose
	name = "PC-22 \"Hognose\""
	desc = "A compact underbarrel pistol chambered in .22 LR. Holds eight rounds. Mounts on a Model 12 Sporter or Model 13 Larker."
	icon = 'modular_rimstation/shiptest_weapons/icons/hognose.dmi'
	icon_state = "hognose"
	w_class = WEIGHT_CLASS_SMALL
	/// The pistol mechanism retains its own chamber and magazine as the module is moved.
	var/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/underbarrel/weapon

/obj/item/shiptest_hognose/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	weapon = new(src, spawn_without_magazine)

/obj/item/shiptest_hognose/Destroy()
	QDEL_NULL(weapon)
	return ..()

/obj/item/shiptest_hognose/examine(mob/user)
	. = ..()
	. += describe_ammo()
	. += span_notice("Use it in hand to eject the magazine. Right-click it in hand to cycle the slide.")

/obj/item/shiptest_hognose/proc/describe_ammo()
	var/rounds = weapon.get_ammo()
	var/chamber_status = weapon.chambered ? "A round is chambered." : "The chamber is empty."
	return span_notice("The Hognose has [rounds] round[rounds == 1 ? "" : "s"] remaining. [chamber_status][weapon.bolt_locked ? " The slide is locked back." : ""]")

/obj/item/shiptest_hognose/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!istype(tool, /obj/item/ammo_box/magazine))
		return ..()
	if(!istype(tool, weapon.accepted_magazine_type))
		balloon_alert(user, "[tool.name] doesn't fit!")
		return ITEM_INTERACT_BLOCKING
	return weapon.item_interaction(user, tool, modifiers)

/obj/item/shiptest_hognose/attack_self(mob/user, modifiers)
	eject_hognose_magazine(user)

/obj/item/shiptest_hognose/attack_self_secondary(mob/user, modifiers)
	return weapon.attack_self_secondary(user, modifiers)

/obj/item/shiptest_hognose/proc/eject_hognose_magazine(mob/user)
	if(!weapon.magazine)
		balloon_alert(user, "no Hognose magazine!")
		return FALSE
	weapon.eject_magazine(user)
	return TRUE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/underbarrel
	abstract_type = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/underbarrel
	name = "PC-22 \"Hognose\""
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/hognose
	can_suppress = FALSE
	pinless = TRUE
	use_pistol_grip = FALSE
	wear_rate = 0

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/underbarrel/Initialize(mapload, spawn_without_magazine = FALSE)
	if(spawn_without_magazine)
		spawnwithmagazine = FALSE
	return ..()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/underbarrel/give_gun_safeties()
	// The host rifle's safety handles both triggers.
	return

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/underbarrel/get_reload_target()
	var/obj/item/shiptest_hognose/mount = loc
	if(!istype(mount))
		return ..()
	if(istype(mount.loc, /obj/item/gun/ballistic/automatic/shiptest_sporter))
		return mount.loc
	return mount

/obj/item/gun/ballistic/automatic/shiptest_sporter/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/shiptest_hognose))
		var/datum/component/seclite_attachable/rail_light = GetComponent(/datum/component/seclite_attachable)
		if(underbarrel || rail_light?.light)
			balloon_alert(user, "underbarrel rail occupied!")
			return ITEM_INTERACT_BLOCKING
		if(!user.transferItemToLoc(tool, src))
			return ITEM_INTERACT_BLOCKING
		underbarrel = tool
		cycle_hognose_action = add_item_action(/datum/action/item_action/shiptest_cycle_hognose)
		update_appearance(UPDATE_OVERLAYS)
		balloon_alert(user, "Hognose mounted")
		return ITEM_INTERACT_SUCCESS
	if(underbarrel)
		if(istype(tool, /obj/item/flashlight/seclite))
			balloon_alert(user, "underbarrel rail occupied!")
			return ITEM_INTERACT_BLOCKING
		if(istype(tool, /obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/hognose))
			return underbarrel.item_interaction(user, tool, modifiers)
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_sporter/Exited(atom/movable/gone, direction)
	. = ..()
	if(!underbarrel || gone != underbarrel)
		return
	underbarrel = null
	remove_item_action(cycle_hognose_action)
	cycle_hognose_action = null
	if(!QDELETED(src))
		update_appearance(UPDATE_OVERLAYS)

/obj/item/gun/ballistic/automatic/shiptest_sporter/examine(mob/user)
	. = ..()
	if(!underbarrel)
		. += span_notice("Its underbarrel rail can take a PC-22 Hognose.")
		return
	. += underbarrel.describe_ammo()
	. += span_notice("Right-click a target to fire the Hognose. The rifle's safety controls both weapons. Use Cycle Hognose for the slide, Alt-right-click the rifle to eject the magazine, or Alt-click it to detach the Hognose.")

/obj/item/gun/ballistic/automatic/shiptest_sporter/update_overlays()
	. = ..()
	if(!underbarrel)
		return
	var/mutable_appearance/mount_overlay = mutable_appearance(underbarrel.icon, "hognose-attached")
	// Shiptest's Sporter rail is at (28, 17) and the Hognose's horizontal offset is 1.
	mount_overlay.pixel_w = 27
	mount_overlay.pixel_z = 17
	. += mount_overlay

/obj/item/gun/ballistic/automatic/shiptest_sporter/click_alt(mob/user)
	if(!underbarrel || !user.is_holding(src))
		return ..()
	var/obj/item/shiptest_hognose/removing = underbarrel
	removing.forceMove(drop_location())
	user.put_in_hands(removing)
	balloon_alert(user, "Hognose detached")
	return CLICK_ACTION_SUCCESS

/obj/item/gun/ballistic/automatic/shiptest_sporter/click_alt_secondary(mob/user)
	if(underbarrel && user.is_holding(src))
		underbarrel.eject_hognose_magazine(user)

/obj/item/gun/ballistic/automatic/shiptest_sporter/interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	if(underbarrel)
		return fire_hognose(interacting_with, user, list2params(modifiers))
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_sporter/ranged_interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	if(underbarrel)
		return fire_hognose(interacting_with, user, list2params(modifiers))
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_sporter/proc/fire_hognose(atom/target, mob/living/user, params)
	if(!user.is_holding(src) || firing_burst || QDELETED(target))
		return ITEM_INTERACT_BLOCKING
	if(SEND_SIGNAL(src, COMSIG_GUN_TRY_FIRE, user, target, user.Adjacent(target), params) & COMPONENT_CANCEL_GUN_FIRE)
		return ITEM_INTERACT_BLOCKING
	if(!can_trigger_gun(user))
		return ITEM_INTERACT_BLOCKING
	var/result = underbarrel.weapon.try_fire_gun(target, user, params)
	return result & ITEM_INTERACT_ANY_BLOCKER ? result : ITEM_INTERACT_BLOCKING

/datum/action/item_action/shiptest_cycle_hognose
	name = "Cycle Hognose"
	desc = "Rack the Hognose slide or release it if it is locked back."
	button_icon = 'modular_rimstation/shiptest_weapons/icons/hognose.dmi'
	button_icon_state = "hognose"

/datum/action/item_action/shiptest_cycle_hognose/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/automatic/shiptest_sporter/rifle = target
	if(!rifle?.underbarrel || !owner.is_holding(rifle))
		return FALSE
	rifle.underbarrel.weapon.attack_self_secondary(owner)
	return TRUE

/obj/item/storage/toolbox/guncase/shiptest_hognose
	name = "Hognose gun case"
	desc = "A large box with a fitted compartment for a PC-22 Hognose and its magazines."
	icon = 'modular_rimstation/shiptest_weapons/icons/guncase.dmi'
	icon_state = "guncase"
	storage_type = /datum/storage/toolbox/guncase/shiptest_hognose
	weapon_to_spawn = /obj/item/shiptest_hognose
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/hognose/empty

/obj/item/storage/toolbox/guncase/shiptest_hognose/PopulateContents()
	new weapon_to_spawn(src, TRUE)
	for(var/magazine_number in 1 to 2)
		new extra_to_spawn(src)

/datum/storage/toolbox/guncase/shiptest_hognose/New(atom/parent, max_slots, max_specific_storage, max_total_storage, rustle_sound, remove_rustle_sound)
	. = ..()
	set_holdable(list(/obj/item/shiptest_hognose, /obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/hognose))
