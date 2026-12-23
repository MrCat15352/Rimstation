/obj/item/gun/ballistic/automatic/shiptest_sporter
	shiptest_controls = TRUE
	name = "Model 12 \"Sporter\""
	desc = "An extremely popular target shooting rifle produced by Serene Outdoors. Inexpensive, widely available, and produced in massive numbers, the Sporter is also popular for hunting small game and ground birds. Chambered in .22 LR."
	desc_controls = "Use in hand to grip with two hands. Right-click in hand to cycle the bolt. Use Aim while gripping with both hands."
	icon = 'modular_rimstation/shiptest_weapons/icons/serene_outdoors.dmi'
	icon_state = "m12"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/serene_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/serene_right.dmi'
	inhand_icon_state = "m12"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/serene_worn.dmi'
	worn_icon_state = "m12"
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	weapon_weight = WEAPON_MEDIUM
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m12_sporter
	bolt_type = BOLT_TYPE_LOCKING
	show_bolt_icon = FALSE
	burst_size = 1
	burst_fire_selection = FALSE
	actions_types = list()
	fire_delay = 0.4 SECONDS
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/claris.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	pickup_sound = 'modular_rimstation/shiptest_weapons/sound/rifle_pickup.ogg'
	vary_fire_sound = FALSE
	light_color = COLOR_VERY_SOFT_YELLOW
	can_suppress = FALSE
	click_on_low_ammo = FALSE
	spread = 15
	recoil = 2
	recoil_backtime_multiplier = 2
	recoil_deviation = 22.5
	/// Wielding takes time before the rifle reaches its stable spread and recoil.
	var/wield_timer
	var/wear_minor_threshold = 300
	var/wear_major_threshold = 700
	var/wear_maximum = 900
	/// The one removable weapon occupying the underbarrel rail.
	var/obj/item/shiptest_hognose/underbarrel
	var/datum/action/item_action/shiptest_cycle_hognose/cycle_hognose_action

/obj/item/gun/ballistic/automatic/shiptest_sporter/Initialize(mapload, spawn_without_magazine = FALSE)
	if(spawn_without_magazine)
		spawnwithmagazine = FALSE
	. = ..()
	AddComponent(/datum/component/shiptest_gun_condition, minor_threshold = wear_minor_threshold, major_threshold = wear_major_threshold, maximum = wear_maximum)
	AddComponent(/datum/component/two_handed)
	AddComponent(/datum/component/scope/shiptest_sporter, range_modifier = 3/7.5, zoom_method = ZOOM_METHOD_ITEM_ACTION, item_action_type = /datum/action/item_action/shiptest_pistol_aim)
	RegisterSignal(src, COMSIG_TWOHANDED_WIELD, PROC_REF(start_grip))
	RegisterSignal(src, COMSIG_TWOHANDED_UNWIELD, PROC_REF(release_grip))

/obj/item/gun/ballistic/automatic/shiptest_sporter/Destroy()
	QDEL_NULL(underbarrel)
	if(wield_timer)
		deltimer(wield_timer)
	if(HAS_TRAIT(src, TRAIT_WIELDED) && ismob(loc))
		var/mob/holder = loc
		holder.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_rifle_grip)
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_sporter/proc/start_grip(datum/source, mob/user)
	SIGNAL_HANDLER
	user.add_movespeed_modifier(/datum/movespeed_modifier/shiptest_rifle_grip)
	wield_timer = addtimer(CALLBACK(src, PROC_REF(stabilize_grip)), underbarrel ? 1.1 SECONDS : 1 SECONDS, TIMER_STOPPABLE)

/obj/item/gun/ballistic/automatic/shiptest_sporter/proc/release_grip(datum/source, mob/user)
	SIGNAL_HANDLER
	user.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_rifle_grip)
	if(wield_timer)
		deltimer(wield_timer)
		wield_timer = null
	spread = initial(spread)
	recoil = initial(recoil)

/obj/item/gun/ballistic/automatic/shiptest_sporter/proc/stabilize_grip()
	wield_timer = null
	if(HAS_TRAIT(src, TRAIT_WIELDED))
		spread = 0
		recoil = 0

/datum/movespeed_modifier/shiptest_rifle_grip
	multiplicative_slowdown = 0.45

/datum/component/scope/shiptest_sporter/RegisterWithParent()
	. = ..()
	RegisterSignal(parent, SIGNAL_REMOVETRAIT(TRAIT_WIELDED), PROC_REF(on_unwielded))

/datum/component/scope/shiptest_sporter/zoom(mob/user)
	var/obj/item/gun/ballistic/automatic/shiptest_sporter/rifle = parent
	if(user.get_active_held_item() != rifle || !HAS_TRAIT(rifle, TRAIT_WIELDED) || rifle.wield_timer)
		return FALSE
	. = ..()
	if(.)
		user.add_movespeed_modifier(/datum/movespeed_modifier/shiptest_pistol_aim)

/datum/component/scope/shiptest_sporter/stop_zooming(mob/user)
	if(!tracker)
		return
	user.remove_movespeed_modifier(/datum/movespeed_modifier/shiptest_pistol_aim)
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_sporter/add_bayonet_point()
	AddComponent(/datum/component/bayonet_attachable, offset_x = 43, offset_y = 17)

/obj/item/gun/ballistic/automatic/shiptest_sporter/add_seclight_point()
	AddComponent(/datum/component/seclite_attachable, light_overlay_icon = 'icons/obj/weapons/guns/flashlights.dmi', light_overlay = "flight", overlay_x = 27, overlay_y = 16)

/obj/item/gun/ballistic/automatic/shiptest_sporter/give_gun_safeties()
	AddComponent(/datum/component/gun_safety/shiptest, TRUE)

/obj/item/gun/ballistic/automatic/shiptest_sporter/attack_self(mob/living/user)
	// The two-handed component owns the primary action.
	return

/obj/item/gun/ballistic/automatic/shiptest_sporter/attack_self_secondary(mob/user, modifiers)
	if(bolt_locked)
		drop_bolt(user)
	else if(recent_rack <= world.time)
		recent_rack = world.time + rack_delay
		rack(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/automatic/shiptest_sporter/chamber_round(spin_cylinder, replace_new_round)
	return ..(spin_cylinder, FALSE)

/obj/item/gun/ballistic/automatic/shiptest_sporter/eject_magazine(mob/user, display_message = TRUE, obj/item/ammo_box/magazine/tac_load = null)
	if(!tac_load)
		return ..()
	..(user, display_message, null)
	if(!do_after(user, 1 SECONDS, target = src, show_progress = FALSE))
		balloon_alert(user, "reload interrupted!")
		return FALSE
	if(magazine || !user.is_holding(tac_load))
		return FALSE
	return insert_magazine(user, tac_load, display_message = FALSE)

/obj/item/gun/ballistic/automatic/shiptest_sporter/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	var/datum/component/shiptest_gun_condition/condition = GetComponent(/datum/component/shiptest_gun_condition)
	condition.record_shot()
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_sporter/handle_chamber(empty_chamber = TRUE, from_firing = TRUE, chamber_next_round = TRUE)
	if(from_firing && chamber_next_round)
		var/datum/component/shiptest_gun_condition/condition = GetComponent(/datum/component/shiptest_gun_condition)
		chamber_next_round = !condition.try_jam()
	return ..(empty_chamber, from_firing, chamber_next_round)

/obj/item/gun/ballistic/automatic/shiptest_sporter/empty
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m12_sporter/empty

/obj/item/gun/ballistic/automatic/shiptest_sporter/larker
	name = "Model 13 \"Larker\""
	desc = "A common after-market modification of the Model 12 \"Sporter\" rifle, keyed to fire a three round burst."
	icon_state = "larker"
	inhand_icon_state = "larker"
	worn_icon_state = "larker"
	actions_types = list(/datum/action/item_action/toggle_firemode/shiptest)
	burst_fire_selection = TRUE
	burst_size = 3
	burst_delay = 0.6
	// Rimstation starts the cooldown at the first shot instead of the last.
	fire_delay = 0.58 SECONDS
	wear_minor_threshold = 240
	wear_major_threshold = 720
	wear_maximum = 1200

/obj/item/gun/ballistic/automatic/shiptest_sporter/larker/burst_select()
	if(firing_burst)
		return
	. = ..()
	if(!burst_fire_selection)
		fire_delay = 0.4 SECONDS

/obj/item/gun/ballistic/automatic/shiptest_sporter/larker/empty
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m12_sporter/empty

/obj/item/storage/toolbox/guncase/shiptest_sporter
	name = "gun case"
	desc = "A large box designed for holding firearms and magazines safely."
	icon = 'modular_rimstation/shiptest_weapons/icons/guncase.dmi'
	icon_state = "guncase"
	storage_type = /datum/storage/toolbox/guncase/shiptest
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_sporter
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m12_sporter/empty
	var/magazine_count = 2

/obj/item/storage/toolbox/guncase/shiptest_sporter/PopulateContents()
	new weapon_to_spawn(src, TRUE)
	for(var/extra_magazine in 1 to magazine_count)
		new extra_to_spawn(src)

/obj/item/storage/toolbox/guncase/shiptest_sporter/larker
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_sporter/larker
	magazine_count = 3
