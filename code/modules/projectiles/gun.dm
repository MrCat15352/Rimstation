#define DUALWIELD_PENALTY_EXTRA_MULTIPLIER 1.4
#define FIRING_PIN_REMOVAL_DELAY 50

/obj/item/gun
	name = "gun"
	desc = "It's a gun. It's pretty terrible, though."
	icon = 'icons/obj/weapons/guns/ballistic.dmi'
	icon_state = "revolver"
	inhand_icon_state = "gun"
	worn_icon_state = "gun"
	abstract_type = /obj/item/gun
	obj_flags = CONDUCTS_ELECTRICITY
	appearance_flags = TILE_BOUND|PIXEL_SCALE|LONG_GLIDE|KEEP_TOGETHER
	slot_flags = ITEM_SLOT_BELT
	custom_materials = list(/datum/material/iron=SHEET_MATERIAL_AMOUNT)
	w_class = WEIGHT_CLASS_NORMAL
	throwforce = 5
	throw_speed = 3
	throw_range = 5
	force = 5
	item_flags = NEEDS_PERMIT
	attack_verb_continuous = list("strikes", "hits", "bashes")
	attack_verb_simple = list("strike", "hit", "bash")
	action_slots = ALL

	// Muzzle Flash
	light_on = FALSE
	light_system = OVERLAY_LIGHT_DIRECTIONAL
	light_range = 3
	light_color = LIGHT_COLOR_ORANGE
	light_power = 0.5
	var/can_muzzle_flash = TRUE
	/// Muzzle Flash Duration
	var/light_time = 0.1 SECONDS

	var/gun_flags = NONE

	var/fire_sound = 'sound/items/weapons/gun/pistol/shot.ogg'
	var/vary_fire_sound = TRUE
	var/fire_sound_volume = 50
	var/fire_sound_acoustic_profile = /datum/acoustic_event_profile/weapon_report
	/// Exact casing captured at the firing boundary; avoids relying on chamber state after casing ejection/racking.
	var/obj/item/ammo_casing/acoustic_firing_casing = null
	/// Reserved channel for this gun's currently playing acoustic tail.
	var/acoustic_tail_channel = null
	/// Timer that releases the reserved tail channel after the sample finishes.
	var/acoustic_tail_timer = null
	var/dry_fire_sound = 'sound/items/weapons/gun/general/dry_fire.ogg'
	var/dry_fire_sound_volume = 30
	/// Whether or not a message is displayed when fired
	var/suppressed = SUPPRESSED_NONE
	var/can_suppress = FALSE
	var/suppressed_sound = 'sound/items/weapons/gun/general/heavy_shot_suppressed.ogg'
	var/suppressed_volume = 60
	/// Whether a gun can be unsuppressed. for ballistics, also determines if it generates a suppressor overlay
	var/can_unsuppress = TRUE

	var/clumsy_check = TRUE
	var/obj/item/ammo_casing/chambered = null
	trigger_guard = TRIGGER_GUARD_NORMAL //trigger guard on the weapon, hulks can't fire them with their big meaty fingers
	var/sawn_desc = null //description change if weapon is sawn-off
	var/sawn_off = FALSE
	var/burst_size = 1 //how large a burst is
	/// Delay between shots in a burst.
	var/burst_delay = 2
	/// Delay between bursts (if burst-firing) or individual shots (if weapon is single-fire).
	var/fire_delay = 0 SECONDS
	var/firing_burst = 0 //Prevent the weapon from firing again while already firing
	/// firing cooldown, true if this gun shouldn't be allowed to manually fire
	var/fire_cd = 0
	var/weapon_weight = WEAPON_LIGHT
	///Can we hold up our target with this? Default to yes
	var/can_hold_up = TRUE
	/// If TRUE, and we aim at ourselves, it will initiate a do after to fire at ourselves.
	/// If FALSE it will just try to fire at ourselves straight up.
	var/doafter_self_shoot = TRUE

	/// If TRUE, will fire ITEM_INTERACT_BLOCKING (melee, etc) if the gun has a round already in the chamber, and is waiting to be fired (but cant, usually due to waiting on fire_delay).
	/// If FALSE, nothing changed.
	var/chambered_attack_block = FALSE

	/// Just 'slightly' snowflakey way to modify projectile damage for projectiles fired from this gun.
	var/projectile_damage_multiplier = 1

	/// Even snowflakier way to modify projectile wounding bonus/potential for projectiles fired from this gun.
	var/projectile_wound_bonus = 0

	/// The most reasonable way to modify projectile speed values for projectile fired from this gun. Honest.
	/// Lower values are worse, higher values are better.
	var/projectile_speed_multiplier = 1

	var/spread = 0 //Spread induced by the gun itself.
	var/randomspread = 1 //Set to 0 for shotguns. This is used for weapons that don't fire all their bullets at once.
	var/dual_wield_spread = 24 //additional spread when dual wielding

	///Screen shake when the weapon is fired
	var/recoil = 0
	///a multiplier of the duration the recoil takes to go back to normal view, this is (recoil*recoil_backtime_multiplier)+1
	var/recoil_backtime_multiplier = 1.5
	///this is how much deviation the gun recoil can have, recoil pushes the screen towards the reverse angle you shot + some deviation which this is the max.
	var/recoil_deviation = 20
	/// Used as the min value when calculating recoil
	/// Affected by a player's min_recoil_multiplier preference, so keep in mind it can ultimately be 0 regardless
	/// Often utilized as a "purely visual" form of recoil (as it can be disabled)
	var/min_recoil = 0

	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'

	var/obj/item/firing_pin/pin = /obj/item/firing_pin //standard firing pin for most guns
	/// True if a gun dosen't need a pin, mostly used for abstract guns like tentacles and meathooks
	var/pinless = FALSE

	var/ammo_x_offset = 0 //used for positioning ammo count overlay on sprite
	var/ammo_y_offset = 0

	var/pb_knockback = 0

	/// What this gun says when it's gonna shoot inside mail.
	var/about_to_shoot_inside_mail_text = "Its trigger is already pulled!"

	/// Cooldown for the visible message sent from gun flipping.
	COOLDOWN_DECLARE(flip_cooldown)

/obj/item/gun/Initialize(mapload)
	. = ..()
	if(ispath(pin))
		pin = new pin
		pin.gun_insert(new_gun = src, starting = TRUE)

	if(shiptest_controls)
		setup_shiptest_controls()
	add_seclight_point()
	give_gun_safeties() // SKYRAT EDIT ADDITION - GUN SAFETIES
	give_manufacturer_examine() // SKYRAT EDIT ADDITON - MANUFACTURER EXAMINE
	add_bayonet_point()
	add_deep_lore()
	RegisterSignal(src, COMSIG_ITEM_IN_UNWRAPPED_TRAITOR_MAIL, PROC_REF(on_mail_unwrap))

/obj/item/gun/Destroy()
	QDEL_NULL(rim_build)
	if(acoustic_tail_timer)
		deltimer(acoustic_tail_timer)
		acoustic_tail_timer = null
	if(acoustic_tail_channel)
		SSsounds.free_sound_channel(acoustic_tail_channel)
		acoustic_tail_channel = null
	if(isobj(pin)) //Can still be the initial path, then we skip
		QDEL_NULL(pin)
	QDEL_NULL(chambered)
	return ..()

/obj/item/gun/apply_fantasy_bonuses(bonus)
	. = ..()
	fire_delay = modify_fantasy_variable("fire_delay", fire_delay, -bonus, 0)
	burst_delay = modify_fantasy_variable("burst_delay", burst_delay, -bonus, 0)
	projectile_damage_multiplier = modify_fantasy_variable("projectile_damage_multiplier", projectile_damage_multiplier, bonus/10, 0.1)

/obj/item/gun/remove_fantasy_bonuses(bonus)
	fire_delay = reset_fantasy_variable("fire_delay", fire_delay)
	burst_delay = reset_fantasy_variable("burst_delay", burst_delay)
	projectile_damage_multiplier = reset_fantasy_variable("projectile_damage_multiplier", projectile_damage_multiplier)
	return ..()

/// Handles adding [the seclite mount component][/datum/component/seclite_attachable] to the gun.
/// If the gun shouldn't have a seclight mount, override this with a return.
/// Or, if a child of a gun with a seclite mount has slightly different behavior or icons, extend this.
/obj/item/gun/proc/add_seclight_point()
	return

/// Similarly to add_seclight_point(), handles [the bayonet attachment component][/datum/component/bayonet_attachable]
/obj/item/gun/proc/add_bayonet_point()
	return

/// For when you want to add the lore element to a gun, this is the proc to use.
/obj/item/gun/proc/add_deep_lore()
	return

/obj/item/gun/Exited(atom/movable/gone, direction)
	. = ..()
	if(gone == pin)
		pin = null
	if(gone == chambered)
		chambered = null
		update_appearance()

/// Clears var and updates icon.
/obj/item/gun/proc/clear_suppressor()
	if(!can_unsuppress)
		return
	suppressed = SUPPRESSED_NONE
	update_appearance()

/obj/item/gun/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	. = ..()
	if(isliving(hit_atom))
		var/mob/living/thrower = throwingdatum?.get_thrower()
		if(!isliving(thrower))
			return
		toss_gun_hard(thrower, hit_atom)

/obj/item/gun/proc/toss_gun_hard(mob/living/thrower, mob/living/target) //throw a gun at them. They don't expect it.
	if(isnull(thrower))
		return FALSE
	if(!HAS_TRAIT(thrower, TRAIT_TOSS_GUN_HARD))
		return FALSE
	target.Knockdown(0.5 SECONDS)
	target.apply_damage(damage = max(w_class * 5 - throwforce, 10), damagetype = BRUTE, def_zone = thrower.zone_selected, wound_bonus = CANT_WOUND, attacking_item = src)
	return TRUE

/obj/item/gun/examine(mob/user)
	. = ..()
	if(!pinless)
		if(pin)
			. += "It has \a [pin] installed."
			if(pin.pin_removable)
				. += span_info("[pin] looks like [pin.p_they()] could be removed with some <b>tools</b>.")
			else
				. += span_info("[pin] looks like [pin.p_theyre()] firmly locked in, [pin.p_they()] look[pin.p_s()] impossible to remove.")
		else
			. += "It doesn't have a <b>firing pin</b> installed, and won't fire."

	var/healthpercent = (atom_integrity/max_integrity) * 100
	switch(healthpercent)
		if(60 to 95)
			. += span_info("It looks slightly damaged.")
		if(25 to 60)
			. += span_warning("It appears heavily damaged.")
		if(0 to 25)
			. += span_boldwarning("It's falling apart!")

//called after the gun has successfully fired its chambered ammo.
/obj/item/gun/proc/process_chamber(empty_chamber = TRUE, from_firing = TRUE, chamber_next_round = TRUE)
	handle_chamber(empty_chamber, from_firing, chamber_next_round)
	SEND_SIGNAL(src, COMSIG_GUN_CHAMBER_PROCESSED)

/obj/item/gun/proc/handle_chamber(empty_chamber = TRUE, from_firing = TRUE, chamber_next_round = TRUE)
	return

//check if there's enough ammo/energy/whatever to shoot one time
//i.e if clicking would make it shoot
/obj/item/gun/proc/can_shoot()
	return TRUE

/obj/item/gun/proc/tk_firing(mob/living/user)
	return !user.contains(src)

/obj/item/gun/proc/shoot_with_empty_chamber(mob/living/user as mob|obj)
	balloon_alert_to_hearers("*click*")
	playsound(src, dry_fire_sound, dry_fire_sound_volume, TRUE, acoustic_profile = /datum/acoustic_event_profile/weapon_handling)

/obj/item/gun/proc/fire_sounds(list/precomputed_listeners = null)
	var/sound_to_play = suppressed ? suppressed_sound : fire_sound
	if(suppressed)
		playsound(src, sound_to_play, suppressed_volume, vary_fire_sound, extrarange = SILENCED_SOUND_EXTRARANGE, falloff_distance = 0, acoustic_profile = /datum/acoustic_event_profile/weapon_report, precomputed_listeners = precomputed_listeners, use_precomputed_listeners = !isnull(precomputed_listeners))
	else
		playsound(src, sound_to_play, fire_sound_volume, vary_fire_sound, acoustic_profile = fire_sound_acoustic_profile, precomputed_listeners = precomputed_listeners, use_precomputed_listeners = !isnull(precomputed_listeners))
	return sound_to_play

/// Selects a tail from the fired casing's bank using the firing room's exact tail class.
/// A missing casing bank or room entry intentionally means no tail; weapon defaults are not substituted.
/obj/item/gun/proc/play_fire_sound_tail(turf/firing_origin, was_suppressed = FALSE, list/precomputed_listeners = null, obj/item/ammo_casing/fired_ammunition = null)
	// A null list requests discovery. An empty list means discovery found nobody.
	if(!firing_origin || (!isnull(precomputed_listeners) && !length(precomputed_listeners)))
		return
	fired_ammunition ||= acoustic_firing_casing || chambered
	var/datum/acoustic_soundbank/soundbank = GLOB.acoustic_system.get_ammunition_soundbank(fired_ammunition, was_suppressed)
	if(!soundbank)
		return
	// An active tail does not block the next shot. Reuse the weapon's reserved channel;
	// playsound() on that channel replaces the previous tail instance for each listener.
	// Do not spend sound channels or propagation work on tails in vacuum or a space room.
	if(istype(firing_origin, /turf/open/space))
		return
	var/datum/gas_mixture/source_air = firing_origin.return_air()
	if(!source_air || source_air.return_pressure() < SOUND_MINIMUM_PRESSURE)
		return
	var/datum/acoustic_room_profile/source_room = GLOB.acoustic_system.get_room_profile(firing_origin)
	if(!source_room || istype(source_room, /datum/acoustic_room_profile/space))
		return
	var/tail_sound = soundbank.room_tails[source_room.room_sound_tail]
	if(!tail_sound)
		return
	// Reserve a channel only while this tail is actually playing. Reusing the same
	// channel for this gun prevents automatic fire from consuming one channel per shot.
	if(!acoustic_tail_channel)
		acoustic_tail_channel = SSsounds.reserve_sound_channel()
	if(!acoustic_tail_channel)
		return
	// The reserved channel is deliberately reused on every shot. Cancel the previous
	// release timer before retriggering, otherwise it could free the channel while this
	// newer tail is still playing.
	if(acoustic_tail_timer)
		deltimer(acoustic_tail_timer)
		acoustic_tail_timer = null
	var/origin_x = firing_origin.x
	var/origin_y = firing_origin.y
	var/origin_z = firing_origin.z
	play_weapon_sound_tail(origin_x, origin_y, origin_z, tail_sound, soundbank.tail_volume, FALSE, soundbank.get_tail_extrarange(was_suppressed), soundbank.tail_acoustic_profile, precomputed_listeners, acoustic_tail_channel)
	// get_sound_length returns deciseconds (the ambience subsystem consumes it directly
	// as a decisecond cooldown); addtimer also uses deciseconds. Keep a conservative
	// fallback for builds without rust_g or assets whose duration cannot be resolved.
	var/tail_lifetime = 30
	if(RUST_G)
		var/tail_duration = SSsounds.get_sound_length(tail_sound)
		if(tail_duration > 0)
			tail_lifetime = max(1, round(tail_duration) + 1)
	acoustic_tail_timer = addtimer(CALLBACK(src, PROC_REF(release_acoustic_tail_channel)), tail_lifetime, TIMER_STOPPABLE)

/obj/item/gun/proc/release_acoustic_tail_channel()
	acoustic_tail_timer = null
	if(acoustic_tail_channel)
		SSsounds.free_sound_channel(acoustic_tail_channel)
		acoustic_tail_channel = null

/obj/item/gun/proc/muzzle_flash_on()
	if (can_muzzle_flash)
		set_light_on(TRUE)
		addtimer(CALLBACK(src, PROC_REF(muzzle_flash_off)), light_time, TIMER_UNIQUE | TIMER_OVERRIDE)
	else
		muzzle_flash_off()

/obj/item/gun/proc/muzzle_flash_off()
	set_light_on(FALSE)

/obj/item/gun/proc/shoot_live_shot(mob/living/user, pointblank = FALSE, atom/pbtarget = null, message = TRUE)
	if(!tk_firing(user))
		var/actual_angle = get_angle((user || get_turf(src)), pbtarget)
		simulate_recoil(user, recoil, actual_angle)
	var/turf/firing_origin = get_turf(src)
	var/list/shot_sound_listeners
	var/obj/item/ammo_casing/fired_ammunition = acoustic_firing_casing || chambered
	// Suppressed ballistic shots previously skipped this shared query. The report and
	// tail then each performed their own listener discovery, doubling the spatial lookup
	// cost during automatic fire. Discover one superset for both layers.
	var/needs_shared_weapon_listeners = !suppressed || istype(src, /obj/item/gun/ballistic)
	if(firing_origin && needs_shared_weapon_listeners)
		var/report_profile_path = suppressed ? /datum/acoustic_event_profile/weapon_report : fire_sound_acoustic_profile
		var/datum/acoustic_event_profile/report_profile = GLOB.acoustic_system.get_event_profile(report_profile_path)
		var/report_base_range = SOUND_RANGE + (suppressed ? SILENCED_SOUND_EXTRARANGE : 0)
		var/report_listener_range = report_base_range * (report_profile ? report_profile.range_multiplier : 1)
		var/combined_listener_range = report_listener_range
		// Only unsuppressed tails can extend the listener search beyond the report.
		if(!suppressed)
			var/datum/acoustic_soundbank/soundbank = GLOB.acoustic_system.get_ammunition_soundbank(fired_ammunition)
			var/datum/acoustic_room_profile/source_room = soundbank ? GLOB.acoustic_system.get_room_profile(firing_origin) : null
			if(source_room && soundbank.room_tails[source_room.room_sound_tail])
				var/datum/acoustic_event_profile/tail_profile = GLOB.acoustic_system.get_event_profile(soundbank.tail_acoustic_profile)
				var/tail_listener_range = (SOUND_RANGE + soundbank.tail_range) * (tail_profile ? tail_profile.range_multiplier : 1)
				combined_listener_range = max(combined_listener_range, tail_listener_range)
		shot_sound_listeners = get_acoustic_sound_listener_candidates(firing_origin, combined_listener_range)
	play_fire_sound_tail(firing_origin, !!suppressed, shot_sound_listeners, fired_ammunition)
	acoustic_firing_casing = null
	fire_sounds(shot_sound_listeners)
	muzzle_flash_on()
	if(suppressed || !message)
		return FALSE
	if(tk_firing(user))
		visible_message(
			span_danger("[src] fires itself[pointblank ? " point blank at [pbtarget]!" : "!"]"),
			blind_message = span_hear("You hear a gunshot!"),
			vision_distance = COMBAT_MESSAGE_RANGE
		)
	else if(pointblank)
		if(user == pbtarget)
			user.visible_message(
				span_danger("[user] fires [src] point blank at [user.p_them()]self!"),
				span_userdanger("You fire [src] point blank at yourself!"),
				span_hear("You hear a gunshot!"),
				vision_distance = COMBAT_MESSAGE_RANGE,
				visible_message_flags = ALWAYS_SHOW_SELF_MESSAGE,
			)
		else
			user.visible_message(
				span_danger("[user] fires [src] point blank at [pbtarget]!"),
				span_danger("You fire [src] point blank at [pbtarget]!"),
				span_hear("You hear a gunshot!"),
				vision_distance = COMBAT_MESSAGE_RANGE,
				ignored_mobs = pbtarget,
				visible_message_flags = ALWAYS_SHOW_SELF_MESSAGE,
			)
			to_chat(pbtarget, span_userdanger("[user] fires [src] point blank at you!"))
		if(pb_knockback > 0 && ismob(pbtarget))
			var/mob/PBT = pbtarget
			var/atom/throw_target = get_edge_target_turf(PBT, user.dir)
			PBT.throw_at(throw_target, pb_knockback, 2)
	else if(!tk_firing(user))
		user.visible_message(
			span_danger("[user] fires [src]!"),
			span_danger("You fire [src]!"),
			span_hear("You hear a gunshot!"),
			vision_distance = COMBAT_MESSAGE_RANGE,
			ignored_mobs = user,
			visible_message_flags = ALWAYS_SHOW_SELF_MESSAGE,
		)

	if(chambered?.integrity_damage)
		take_damage(chambered.integrity_damage, sound_effect = FALSE)
	return TRUE

/obj/item/gun/atom_destruction(damage_flag)
	if(!isliving(loc))
		return ..()
	var/mob/living/holder = loc
	if(holder.is_holding(src) && !IS_UNCONSCIOUS(holder))
		to_chat(holder, span_boldwarning("[src] breaks down!"))
		holder.playsound_local(get_turf(src), 'sound/items/weapons/smash.ogg', 50, TRUE)
	return ..()

/obj/item/gun/emp_act(severity)
	. = ..()
	if(!(. & EMP_PROTECT_CONTENTS))
		for(var/obj/inside in contents)
			inside.emp_act(severity)

/obj/item/gun/attack_self_secondary(mob/user, modifiers)
	. = ..()
	if(.)
		return

	if(pinless)
		return

	if(!HAS_TRAIT(user, TRAIT_GUNFLIP))
		return

	SpinAnimation(4, 2) // The spin happens regardless of the cooldown

	if(!COOLDOWN_FINISHED(src, flip_cooldown))
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

	COOLDOWN_START(src, flip_cooldown, 3 SECONDS)
	if(HAS_TRAIT(user, TRAIT_CLUMSY) && prob(40))
		// yes this will sound silly for bows and wands, but that's a "gun" moment for you
		user.visible_message(
			span_danger("While trying to flip [src] [user] pulls the trigger accidentally!"),
			span_userdanger("While trying to flip [src] you pull the trigger accidentally!"),
		)
		process_fire(user, user, FALSE, user.get_random_valid_zone(even_weights = TRUE))
		user.dropItemToGround(src, TRUE)
	else
		user.visible_message(
			span_notice("[user] spins [src] around [user.p_their()] finger by the trigger. That's pretty badass."),
			span_notice("You spin [src] around your finger by the trigger. That's pretty badass."),
		)
		playsound(src, 'sound/items/handling/ammobox_pickup.ogg', 20, FALSE)

	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	var/fired = try_fire_gun(interacting_with, user, list2params(modifiers))
	if(!fired && chambered_attack_block == TRUE && can_shoot() && isliving(interacting_with))
		return ITEM_INTERACT_BLOCKING
	return fired

/obj/item/gun/interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	if(user.combat_mode && isliving(interacting_with) && get_dist(user, interacting_with) < 2) //Bubber edit - ORIGINAL: if(user.combat_mode && isliving(interacting_with)) - distance check so you can hold up in combat mode
		return ITEM_INTERACT_SKIP_TO_ATTACK // Gun bash / bayonet attack

	if(!can_hold_up || !isliving(interacting_with))
		return interact_with_atom(interacting_with, user, modifiers)

	var/datum/component/gunpoint/gunpoint_component = user.GetComponent(/datum/component/gunpoint)
	if (gunpoint_component)
		balloon_alert(user, "already holding [gunpoint_component.target == interacting_with ? "them" : "someone"] up!")
		return ITEM_INTERACT_BLOCKING
	if (user == interacting_with)
		balloon_alert(user, "can't hold yourself up!")
		return ITEM_INTERACT_BLOCKING

	if(do_after(user, 0.5 SECONDS, interacting_with))
		user.AddComponent(/datum/component/gunpoint, interacting_with, src)
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/ranged_interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	return try_fire_gun(interacting_with, user, list2params(modifiers))

/obj/item/gun/ranged_interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	if(IN_GIVEN_RANGE(user, interacting_with, GUNPOINT_SHOOTER_STRAY_RANGE))
		return interact_with_atom_secondary(interacting_with, user, modifiers)
	return ..()

/obj/item/gun/proc/try_fire_gun(atom/target, mob/living/user, params)
	return fire_gun(target, user, user.Adjacent(target), params)

/obj/item/gun/proc/fire_gun(atom/target, mob/living/user, flag, params)
	if(QDELETED(target))
		return NONE
	if(rim_build && !rim_build.complete())
		if(user)
			balloon_alert(user, "оружие не собрано!")
		return ITEM_INTERACT_BLOCKING
	if(firing_burst)
		return NONE

	if(SEND_SIGNAL(user, COMSIG_MOB_TRYING_TO_FIRE_GUN, src, target, flag, params) & COMPONENT_CANCEL_GUN_FIRE)
		return NONE

	if(SEND_SIGNAL(src, COMSIG_GUN_TRY_FIRE, user, target, flag, params) & COMPONENT_CANCEL_GUN_FIRE)
		return NONE
	if(flag) //It's adjacent, is the user, or is on the user's person
		if(target in user.contents) //can't shoot stuff inside us.
			return NONE
		if(!ismob(target)) //melee attack
			return NONE
		if(target == user && (user.zone_selected != BODY_ZONE_PRECISE_MOUTH && doafter_self_shoot)) //so we can't shoot ourselves (unless mouth selected)
			return NONE

	if(istype(user))//Check if the user can use the gun, if the user isn't alive(turrets) assume it can.
		var/mob/living/L = user
		if(!can_trigger_gun(L))
			return NONE

	if(flag && doafter_self_shoot && user.zone_selected == BODY_ZONE_PRECISE_MOUTH)
		return handle_suicide(user, target, params)

	if(!can_shoot()) //Just because you can pull the trigger doesn't mean it can shoot.
		shoot_with_empty_chamber(user)
		return user.combat_mode ? ITEM_INTERACT_SKIP_TO_ATTACK : ITEM_INTERACT_BLOCKING

	if(check_botched(user, target))
		return NONE

	var/obj/item/bodypart/other_hand = user.has_hand_for_held_index(user.get_inactive_hand_index()) //returns non-disabled inactive hands
	if(weapon_weight == WEAPON_HEAVY && (user.get_inactive_held_item() || !other_hand))
		balloon_alert(user, "use both hands!")
		return ITEM_INTERACT_BLOCKING
	//DUAL (or more!) WIELDING
	var/bonus_spread = 0
	var/loop_counter = 0
	if(user.combat_mode && !HAS_TRAIT(user, TRAIT_NO_GUN_AKIMBO))
		for(var/obj/item/gun/gun in user.held_items)
			if(gun == src || gun.weapon_weight >= WEAPON_MEDIUM)
				continue
			else if(gun.can_trigger_gun(user, akimbo_usage = TRUE))
				bonus_spread += dual_wield_spread
				loop_counter++
				addtimer(CALLBACK(gun, TYPE_PROC_REF(/obj/item/gun, process_fire), target, user, TRUE, params, null, bonus_spread), loop_counter)

	return process_fire(target, user, TRUE, params, null, bonus_spread)

/obj/item/gun/proc/check_botched(mob/living/user, atom/target)
	if(clumsy_check)
		if(istype(user))
			if(HAS_TRAIT(user, TRAIT_CLUMSY) && prob(40))
				var/target_zone = user.get_random_valid_zone(blacklisted_parts = list(BODY_ZONE_CHEST, BODY_ZONE_HEAD, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM), even_weights = TRUE, bypass_warning = TRUE)
				if(!target_zone)
					return
				to_chat(user, span_userdanger("You shoot yourself in the foot with [src]!"))
				process_fire(user, user, FALSE, null, target_zone)
				SEND_SIGNAL(user, COMSIG_MOB_CLUMSY_SHOOT_FOOT)
				if(!tk_firing(user) && !HAS_TRAIT(src, TRAIT_NODROP))
					user.dropItemToGround(src, TRUE)
				return TRUE

/obj/item/gun/can_trigger_gun(mob/living/user, akimbo_usage)
	. = ..()
	if(!handle_pins(user))
		return FALSE

/obj/item/gun/proc/handle_pins(mob/living/user)
	if(pinless)
		return TRUE
	if(pin)
		if(pin.pin_auth(user) || (pin.obj_flags & EMAGGED))
			return TRUE
		else
			pin.auth_fail(user)
			return FALSE
	else
		to_chat(user, span_warning("[src]'s trigger is locked. This weapon doesn't have a firing pin installed!"))
		balloon_alert(user, "trigger locked, firing pin needed!")
	return FALSE

/// Called to put ammo back in a gun which recharges itself, should call super if successful
/obj/item/gun/proc/recharge_newshot()
	SEND_SIGNAL(src, COMSIG_GUN_REPLENISHED_CHARGE)

/obj/item/gun/proc/process_burst(mob/living/user, atom/target, message = TRUE, params=null, zone_override = "", random_spread = 0, burst_spread_mult = 0, iteration = 0)
	if(!user || !firing_burst || (rim_build && !rim_build.complete()))
		firing_burst = FALSE
		return FALSE
	if(!issilicon(user))
		if(iteration > 1 && !(user.is_holding(src))) //for burst firing
			firing_burst = FALSE
			return FALSE
	if(!chambered?.loaded_projectile)
		shoot_with_empty_chamber(user)
		firing_burst = FALSE
		return FALSE

	if(HAS_TRAIT(user, TRAIT_PACIFISM) && chambered.harmful) // Is the bullet chambered harmful?
		to_chat(user, span_warning("[src] is lethally chambered! You don't want to risk harming anyone..."))
		firing_burst = FALSE
		return FALSE

	var/sprd = 0
	if(randomspread)
		sprd = round((rand(0, 1) - 0.5) * DUALWIELD_PENALTY_EXTRA_MULTIPLIER * (random_spread))
	else //Smart spread
		sprd = round((((burst_spread_mult/burst_size) * iteration) - (0.5 + (burst_spread_mult * 0.25))) * (random_spread))
	before_firing(target,user)
	if(istype(src, /obj/item/gun/ballistic))
		acoustic_firing_casing = chambered
	if(!chambered.fire_casing(target, user, params, 0, suppressed, zone_override, sprd, src))
		acoustic_firing_casing = null
		shoot_with_empty_chamber(user)
		firing_burst = FALSE
		return FALSE
	shoot_live_shot(user, get_dist(user, target) <= 1, target, message)
	acoustic_firing_casing = null
	if (iteration >= burst_size)
		firing_burst = FALSE

	process_chamber()
	update_appearance()
	return TRUE

/**
 * Calculates the final recoil value applied when firing a gun.
 *
 * Arguments:
 * * user - The living mob attempting to fire the gun. Used for preference lookups.
 * * recoil_amount - The raw recoil value to be processed before clamping.
 *
 * Returns:
 * The clamped recoil value after applying all modifiers.
 */
/obj/item/gun/proc/calculate_recoil(mob/living/user, recoil_amount = 0)
	var/used_min_recoil = min_recoil
	if(user.client)
		used_min_recoil *= (user.client.prefs.read_preference(/datum/preference/numeric/min_recoil_multiplier) / 100)
	return clamp(recoil_amount, used_min_recoil, INFINITY)

/**
 * Simulates firearm recoil and applies camera feedback when firing.
 *
 * Arguments:
 * * user - The mob firing the gun. Used for recoil calculation and camera shake.
 * * recoil_amount - The base recoil value before modifiers.
 * * firing_angle - The firing direction used to determine camera kick direction.
 */
/obj/item/gun/proc/simulate_recoil(mob/living/user, recoil_amount = 0, firing_angle)
	var/total_recoil = calculate_recoil(user, recoil_amount)

	var/actual_angle = firing_angle + rand(-recoil_deviation, recoil_deviation) + 180
	if(actual_angle > 360)
		actual_angle -= 360
	if(total_recoil > 0)
		recoil_camera(user, total_recoil + 1, (total_recoil * recoil_backtime_multiplier)+1, total_recoil, actual_angle)

///returns true if the gun successfully fires
/obj/item/gun/proc/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	// Direct and delayed fire paths can bypass fire_gun().
	if(rim_build && !rim_build.complete())
		return NONE
	var/base_bonus_spread = 0
	if(user)
		var/list/bonus_spread_values = list(base_bonus_spread, bonus_spread)
		SEND_SIGNAL(user, COMSIG_MOB_FIRED_GUN, src, target, params, zone_override, bonus_spread_values)
		base_bonus_spread = bonus_spread_values[MIN_BONUS_SPREAD_INDEX]
		bonus_spread = bonus_spread_values[MAX_BONUS_SPREAD_INDEX]

	SEND_SIGNAL(src, COMSIG_GUN_FIRED, user, target, params, zone_override)

	add_fingerprint(user)

	if(fire_cd)
		return NONE

	//Vary by at least this much
	var/randomized_bonus_spread = rand(base_bonus_spread, bonus_spread)
	var/randomized_gun_spread = spread ? rand(0, spread) : 0
	var/total_random_spread = max(0, randomized_bonus_spread + randomized_gun_spread)
	var/burst_spread_mult = rand()

	var/modified_burst_delay = burst_delay
	var/modified_fire_delay = fire_delay
	if(user && HAS_TRAIT(user, TRAIT_DOUBLE_TAP))
		modified_burst_delay = ROUND_UP(burst_delay * 0.5)
		modified_fire_delay = ROUND_UP(fire_delay * 0.5)

	if(burst_size > 1)
		firing_burst = TRUE
		fire_cd = TRUE
		for(var/i = 1 to burst_size)
			addtimer(CALLBACK(src, PROC_REF(process_burst), user, target, message, params, zone_override, total_random_spread, burst_spread_mult, i), modified_burst_delay * (i - 1))
		addtimer(CALLBACK(src, PROC_REF(reset_fire_cd)), modified_fire_delay) // One cooldown for the entire burst.

	else
		if(!chambered)
			shoot_with_empty_chamber(user)
			return user.combat_mode ? ITEM_INTERACT_SKIP_TO_ATTACK : NONE
		if(HAS_TRAIT(user, TRAIT_PACIFISM) && chambered.harmful) // If the user has the pacifist trait, then they won't be able to fire [src] if the round chambered inside of [src] is lethal.
			to_chat(user, span_warning("[src] is lethally chambered! You don't want to risk harming anyone..."))
			return NONE
		var/sprd = round((rand(0, 1) - 0.5) * DUALWIELD_PENALTY_EXTRA_MULTIPLIER * total_random_spread)
		before_firing(target,user)
		if(!chambered.fire_casing(target, user, params, 0, suppressed, zone_override, sprd, src))
			shoot_with_empty_chamber(user)
			return user.combat_mode ? ITEM_INTERACT_SKIP_TO_ATTACK : NONE

		shoot_live_shot(user, get_dist(user, target) <= 1, target, message)
		// If gun gets destroyed as a result of firing
		if (!QDELETED(src))
			process_chamber()
			update_appearance()
			fire_cd = TRUE
			addtimer(CALLBACK(src, PROC_REF(reset_fire_cd)), modified_fire_delay)

	user?.update_held_items()
	SSblackbox.record_feedback("tally", "gun_fired", 1, type)
	return TRUE

/obj/item/gun/proc/reset_fire_cd()
	fire_cd = FALSE

/obj/item/gun/screwdriver_act(mob/living/user, obj/item/I)
	. = ..()
	if(.)
		return
	if(!user.can_perform_action(src, FORBID_TELEKINESIS_REACH))
		return
	if(pin?.pin_removable && user.is_holding(src))
		user.visible_message(span_warning("[user] attempts to remove [pin] from [src] with [I]."),
		span_notice("You attempt to remove [pin] from [src]. (It will take [DisplayTimeText(FIRING_PIN_REMOVAL_DELAY)].)"), null, 3)
		if(I.use_tool(src, user, FIRING_PIN_REMOVAL_DELAY, volume = 50))
			if(!pin) //check to see if the pin is still there, or we can spam messages by clicking multiple times during the tool delay
				return
			user.visible_message(span_notice("[pin] is pried out of [src] by [user], destroying the pin in the process."),
								span_warning("You pry [pin] out with [I], destroying the pin in the process."), null, 3)
			QDEL_NULL(pin)
			return ITEM_INTERACT_SUCCESS

/obj/item/gun/welder_act(mob/living/user, obj/item/I)
	. = ..()
	if(.)
		return
	if(!user.can_perform_action(src, FORBID_TELEKINESIS_REACH))
		return
	if(pin?.pin_removable && user.is_holding(src))
		user.visible_message(span_warning("[user] attempts to remove [pin] from [src] with [I]."),
		span_notice("You attempt to remove [pin] from [src]. (It will take [DisplayTimeText(FIRING_PIN_REMOVAL_DELAY)].)"), null, 3)
		if(I.use_tool(src, user, FIRING_PIN_REMOVAL_DELAY, 5, volume = 50))
			if(!pin) //check to see if the pin is still there, or we can spam messages by clicking multiple times during the tool delay
				return
			user.visible_message(span_notice("[pin] is spliced out of [src] by [user], melting part of the pin in the process."),
								span_warning("You splice [pin] out of [src] with [I], melting part of the pin in the process."), null, 3)
			QDEL_NULL(pin)
			return TRUE

/obj/item/gun/wirecutter_act(mob/living/user, obj/item/I)
	. = ..()
	if(.)
		return
	if(!user.can_perform_action(src, FORBID_TELEKINESIS_REACH))
		return
	if(pin?.pin_removable && user.is_holding(src))
		user.visible_message(span_warning("[user] attempts to remove [pin] from [src] with [I]."),
		span_notice("You attempt to remove [pin] from [src]. (It will take [DisplayTimeText(FIRING_PIN_REMOVAL_DELAY)].)"), null, 3)
		if(I.use_tool(src, user, FIRING_PIN_REMOVAL_DELAY, volume = 50))
			if(!pin) //check to see if the pin is still there, or we can spam messages by clicking multiple times during the tool delay
				return
			user.visible_message(span_notice("[pin] is ripped out of [src] by [user], mangling the pin in the process."),
								span_warning("You rip [pin] out of [src] with [I], mangling the pin in the process."), null, 3)
			QDEL_NULL(pin)
			return TRUE

/obj/item/gun/animate_atom_living(mob/living/owner)
	return new /mob/living/basic/mimic/copy/ranged(drop_location(), src, owner)

/obj/item/gun/proc/handle_suicide(mob/living/carbon/human/user, mob/living/carbon/human/target, params, bypass_timer)
	if(!ishuman(user) || !ishuman(target))
		return NONE

	if(fire_cd)
		return NONE

	if(user == target)
		target.visible_message(span_warning("[user] sticks [src] in [user.p_their()] mouth, ready to pull the trigger..."), \
			span_userdanger("You stick [src] in your mouth, ready to pull the trigger..."))
	else
		target.visible_message(span_warning("[user] points [src] at [target]'s head, ready to pull the trigger..."), \
			span_userdanger("[user] points [src] at your head, ready to pull the trigger..."))

	fire_cd = TRUE

	if(!bypass_timer && (!do_after(user, 12 SECONDS, target) || user.zone_selected != BODY_ZONE_PRECISE_MOUTH))
		if(user)
			if(user == target)
				user.visible_message(span_notice("[user] decided not to shoot."))
			else if(target?.Adjacent(user))
				target.visible_message(span_notice("[user] has decided to spare [target]"), span_notice("[user] has decided to spare your life!"))
		fire_cd = FALSE
		return ITEM_INTERACT_BLOCKING

	fire_cd = FALSE

	target.visible_message(span_warning("[user] pulls the trigger!"), span_userdanger("[(user == target) ? "You pull" : "[user] pulls"] the trigger!"))

	if(!chambered?.loaded_projectile)
		shoot_with_empty_chamber(user)
		return ITEM_INTERACT_BLOCKING

	chambered.loaded_projectile.damage *= 5
	if(chambered.loaded_projectile.wound_bonus != CANT_WOUND)
		chambered.loaded_projectile.wound_bonus += 5 // much more dramatic on multiple pellet'd projectiles really

	var/fired = process_fire(target, user, TRUE, params, BODY_ZONE_HEAD)
	if(!fired && chambered?.loaded_projectile)
		chambered.loaded_projectile.damage /= 5
		if(chambered.loaded_projectile.wound_bonus != CANT_WOUND)
			chambered.loaded_projectile.wound_bonus -= 5
		return NONE
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/proc/unlock() //used in summon guns and as a convience for admins
	if(pin)
		qdel(pin)
	var/obj/item/firing_pin/new_pin = new
	new_pin.gun_insert(new_gun = src, starting = TRUE)

//Happens before the actual projectile creation
/obj/item/gun/proc/before_firing(atom/target,mob/user)
	return

/obj/item/gun/proc/on_mail_unwrap(atom/source, mob/user, obj/item/mail/traitor/letter)
	SIGNAL_HANDLER
	INVOKE_ASYNC(src, PROC_REF(fire_at_opener), user, letter)
	return COMPONENT_TRAITOR_MAIL_HANDLED

/obj/item/gun/proc/fire_at_opener(mob/user, obj/item/mail/traitor/letter)
	if(!user.put_in_hands(src)) //this won't ever fail under normal circumstances, but will happen with the admin versions
		forceMove(user.loc)
	to_chat(user, span_danger("As you open [letter], you see [src] inside! [about_to_shoot_inside_mail_text]"))
	if(!can_shoot())
		shoot_with_empty_chamber(user)
		return
	if(process_fire(user, user, FALSE, zone_override = BODY_ZONE_HEAD))
		forceMove(user.loc)
		throw_at(pick(get_step(user, user.dir)), 1, 3)

#undef FIRING_PIN_REMOVAL_DELAY
#undef DUALWIELD_PENALTY_EXTRA_MULTIPLIER
