/// Shiptest wear rules shared by imported ballistics.
/datum/component/shiptest_gun_condition
	var/gun_wear = 0
	var/shots_since_jam = 0
	var/wear_rate
	var/wear_minor_threshold
	var/wear_major_threshold
	var/wear_maximum

/datum/component/shiptest_gun_condition/Initialize(wear_rate = 1, minor_threshold = 300, major_threshold = 700, maximum = 900)
	if(!istype(parent, /obj/item/gun/ballistic))
		return COMPONENT_INCOMPATIBLE
	src.wear_rate = wear_rate
	wear_minor_threshold = minor_threshold
	wear_major_threshold = major_threshold
	wear_maximum = maximum

/datum/component/shiptest_gun_condition/RegisterWithParent()
	RegisterSignal(parent, COMSIG_ATOM_EXAMINE, PROC_REF(describe_condition))

/datum/component/shiptest_gun_condition/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_ATOM_EXAMINE)

/datum/component/shiptest_gun_condition/proc/record_shot()
	var/obj/item/gun/ballistic/gun = parent
	if(gun.chambered)
		var/obj/item/ammo_casing/shiptest/round = gun.chambered
		var/wear_per_shot = istype(round) ? round.wear_modifier : 1
		gun_wear = min(wear_maximum, gun_wear + wear_rate * wear_per_shot)

/// Same eligibility as ammo_count(FALSE). A jam check only needs the first live round.
/obj/item/ammo_box/magazine/proc/shiptest_has_live_round()
	for(var/obj/item/ammo_casing/round as anything in stored_ammo)
		if(ispath(round) || round?.loaded_projectile)
			return TRUE
	return FALSE

/datum/component/shiptest_gun_condition/proc/try_jam()
	var/obj/item/gun/ballistic/gun = parent
	if(gun.bolt_type == BOLT_TYPE_NO_BOLT || !gun.magazine?.shiptest_has_live_round())
		return FALSE
	shots_since_jam++
	var/jam_chance = gun_wear >= wear_major_threshold ? 30 : (gun_wear >= wear_minor_threshold && shots_since_jam >= 4 ? 10 : 0)
	if(!jam_chance || !prob(jam_chance))
		return FALSE
	gun.bolt_locked = TRUE
	shots_since_jam = 0
	if(ismob(gun.loc))
		gun.balloon_alert(gun.loc, "jammed!")
	playsound(gun, 'modular_rimstation/shiptest_weapons/sound/dry_fire_old.ogg', 50, TRUE, -15)
	return TRUE

/datum/component/shiptest_gun_condition/proc/describe_condition(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	if(!wear_rate)
		return
	if(gun_wear >= wear_major_threshold)
		examine_list += span_warning("It is in critical condition and will suffer from frequent malfunctions.")
	else if(gun_wear >= wear_minor_threshold)
		examine_list += span_warning("It is worn and will occasionally malfunction.")
	else
		examine_list += span_notice("It is in good condition.")

/datum/component/shiptest_gun_condition/proc/can_continue_cleaning(mob/living/user)
	var/obj/item/gun/ballistic/gun = parent
	if(QDELETED(gun))
		return FALSE
	var/datum/component/gun_safety/safety = gun.GetComponent(/datum/component/gun_safety/shiptest)
	if(safety?.safety_currently_on)
		return FALSE
	if((!gun.chambered && !gun.get_ammo()) || !prob(0.5))
		return TRUE
	if(!gun.chambered)
		gun.chamber_round()
		return TRUE
	if(gun.chambered.loaded_projectile)
		to_chat(user, span_warning("The trigger on [gun] gets caught!"))
		gun.process_fire(user, user, message = FALSE)
		return FALSE
	return TRUE
