/obj/item/gun/ballistic/automatic/shiptest_smg/proc/has_bipod_support(mob/living/user)
	if(rim_build && !rim_build.mounted("barrel"))
		return FALSE
	if(!user.is_holding(src) || !HAS_TRAIT(src, TRAIT_WIELDED) || wield_timer)
		return FALSE
	if(user.body_position == LYING_DOWN)
		return TRUE
	var/turf/support_tile = get_step(user, user.dir)
	return (locate(/obj/structure/table) in support_tile) || (locate(/obj/structure/barricade) in support_tile)

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/toggle_field_bipod(mob/living/user)
	if(bipod_user == user)
		fold_field_bipod()
		return TRUE
	if(!has_bipod_support(user))
		balloon_alert(user, "steady both hands against a support!")
		return FALSE
	if(!do_after(user, 0.5 SECONDS, target = src) || bipod_user || !has_bipod_support(user))
		return FALSE
	bipod_user = user
	RegisterSignal(user, COMSIG_MOVABLE_MOVED, PROC_REF(on_bipod_user_moved))
	RegisterSignal(user, COMSIG_LIVING_SET_BODY_POSITION, PROC_REF(on_bipod_position_changed))
	if(has_field_bipod_hand_art)
		inhand_icon_state = "[initial(inhand_icon_state)]_deployed"
	spread = max(0, wielded_spread + bipod_spread_adjustment)
	recoil = max(0, wielded_recoil + bipod_recoil_adjustment)
	update_appearance()
	update_slot_icon()
	balloon_alert(user, "bipod deployed")
	return TRUE

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/on_bipod_user_moved()
	SIGNAL_HANDLER
	fold_field_bipod()

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/on_bipod_position_changed()
	SIGNAL_HANDLER
	fold_field_bipod()

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/fold_field_bipod(refresh = TRUE)
	if(!bipod_user)
		return
	UnregisterSignal(bipod_user, list(COMSIG_MOVABLE_MOVED, COMSIG_LIVING_SET_BODY_POSITION))
	bipod_user = null
	inhand_icon_state = initial(inhand_icon_state)
	spread = wielded_spread
	recoil = wielded_recoil
	if(refresh)
		update_appearance()
		update_slot_icon()

/datum/action/item_action/shiptest_toggle_bipod
	name = "Toggle Bipod"
	desc = "Brace the weapon while prone or against a table or barricade."

/datum/action/item_action/shiptest_toggle_bipod/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/gun = target
	var/mob/living/user = owner
	return gun.toggle_field_bipod(user)

/obj/item/gun/ballistic/automatic/shiptest_smg/dragunov/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	fire_sound = pick(
		'modular_rimstation/shiptest_weapons/sound/svd1.ogg',
		'modular_rimstation/shiptest_weapons/sound/svd2.ogg',
		'modular_rimstation/shiptest_weapons/sound/svd3.ogg',
	)
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/mower/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	var/obj/projectile/round = chambered?.loaded_projectile
	if(round)
		round.icon = 'modular_rimstation/shiptest_weapons/icons/field_projectiles.dmi'
		round.icon_state = "redtrac"
		round.set_light(2, 1, COLOR_SOFT_RED)
	return ..()

/obj/item/suppressor/shiptest_cobra
	name = "Cobra suppressor"
	desc = "A low-profile suppressor fitted to the C-20r and Cobra-20."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_cobra_suppressor.dmi'
	icon_state = "silencer"

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra
	/// The independent model ships with a bare muzzle.
	var/factory_cobra_suppressor = TRUE

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/indie
	factory_cobra_suppressor = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	if(factory_cobra_suppressor)
		install_suppressor(new /obj/item/suppressor/shiptest_cobra(src))

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/suppressor) && !istype(tool, /obj/item/suppressor/shiptest_cobra))
		balloon_alert(user, "[tool.name] doesn't fit!")
		return ITEM_INTERACT_BLOCKING
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/install_suppressor(obj/item/suppressor/new_suppressor)
	suppressor = new_suppressor
	suppressed = new_suppressor.suppression
	can_muzzle_flash = FALSE
	update_appearance()

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/clear_suppressor()
	suppressor = null
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/click_alt(mob/user)
	if(!suppressor || !user.is_holding(src))
		return ..()
	balloon_alert(user, "[suppressor.name] removed")
	user.put_in_hands(suppressor)
	return CLICK_ACTION_SUCCESS
