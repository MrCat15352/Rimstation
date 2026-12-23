/obj/item/stock_parts/power_store/cell/shiptest/support_infinite
	name = "unlimited output power cell"
	maxcharge = 100000

/obj/item/stock_parts/power_store/cell/shiptest/support_infinite/use(used, force = FALSE)
	return used

/obj/item/gun/energy/shiptest/support
	abstract_type = /obj/item/gun/energy/shiptest/support

/obj/item/gun/energy/shiptest/support/particle_rifle
	shiptest_integrated_scope = TRUE
	var/shiptest_aim_delay = 2.5 SECONDS

/obj/projectile/beam/shiptest_support_beam_beam_rifle_hitscan/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	explosion(target, devastation_range = 0, heavy_impact_range = 1, light_impact_range = 3, flash_range = 3, flame_range = 3)

/obj/projectile/bullet/shiptest_support_bullet_spur/fire(fire_angle, atom/direct_target)
	var/obj/item/gun/energy/shiptest/support/slowpoke/slowpoke = fired_from
	if(!istype(slowpoke) || !slowpoke.cell)
		return ..()
	var/charge_fraction = slowpoke.cell.charge / slowpoke.cell.maxcharge
	if(charge_fraction >= 2 / 3)
		icon_state = "spur_low"
		damage = 15
		armour_penetration = 10
		range = 10
		homing = TRUE
		speed = 1 / 0.5
		stamina = 10
	else if(charge_fraction >= 1 / 3)
		icon_state = "spur_medium"
		damage = 20
		armour_penetration = 10
		range = 5
	else
		icon_state = "spur_high"
		damage = 35
		armour_penetration = 20
		range = 2
	return ..()

/obj/item/gun/ballistic/rocketlauncher/shiptest_panzerfaust/update_overlays()
	. = ..()
	. -= "rocketlauncher_loaded"
	if(get_ammo() && icon_exists(icon, "panzerfaust_mag"))
		. += "panzerfaust_mag"

/obj/item/gun/energy/shiptest/support/e40_laser_head
	abstract_type = /obj/item/gun/energy/shiptest/support/e40_laser_head

/obj/item/gun/energy/shiptest/support/e40_laser_head/give_gun_safeties()
	return

/obj/item/gun/ballistic/automatic/shiptest_smg/e40
	desc_controls = "Use in hand to grip with two hands. Use the output action to switch between the laser and the .299 magazine."
	actions_types = list(/datum/action/item_action/shiptest_e40_output, /datum/action/item_action/shiptest_e40_cell)
	var/obj/item/gun/energy/shiptest/support/e40_laser_head/laser_head
	var/laser_mode = TRUE

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	laser_head = new(src)
	var/datum/component/shiptest_cell_socket/socket = laser_head.GetComponent(/datum/component/shiptest_cell_socket)
	socket.handling_gun = src
	apply_output_mode()
	update_appearance()

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/Destroy()
	QDEL_NULL(laser_head)
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/emp_act(severity)
	. = ..()
	if(!(. & EMP_PROTECT_CONTENTS))
		laser_head?.emp_act(severity)

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/get_cell(atom/movable/interface, mob/user)
	return laser_head?.get_cell(interface, user)

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/can_shoot()
	if(laser_mode)
		return laser_head?.can_shoot()
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(!laser_mode)
		return ..()
	var/datum/component/gun_safety/shiptest/safety = GetComponent(/datum/component/gun_safety/shiptest)
	if(safety?.safety_currently_on)
		return NONE
	. = laser_head?.process_fire(target, user, message, params, zone_override, bonus_spread + spread)
	if(.)
		update_appearance()

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(laser_head && istype(tool, /obj/item/stock_parts/power_store/cell/shiptest))
		. = laser_head.item_interaction(user, tool, modifiers)
		update_appearance()
		return
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/update_overlays()
	. = ..()
	if(magazine && icon_exists(icon, "e40_mag"))
		. += "e40_mag"
	if(!laser_head?.cell)
		return
	var/charge_ratio = laser_head.get_charge_ratio()
	var/charge_state = charge_ratio ? "[initial(icon_state)]_charge[charge_ratio]" : "[initial(icon_state)]_chargeempty"
	if(icon_exists(icon, charge_state))
		. += charge_state
	var/cell_state = "[initial(icon_state)]_cell"
	if(icon_exists(icon, cell_state))
		. += cell_state

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/examine(mob/user)
	. = ..()
	. += span_notice("The output is set to [laser_mode ? "laser" : "ballistic"] mode.")
	if(laser_head?.cell)
		. += span_notice("The power cell is [laser_head.cell.percent()]% charged.")
	else
		. += span_notice("The laser assembly does not have a power cell.")

/obj/item/gun/ballistic/automatic/shiptest_smg/e40/proc/apply_output_mode()
	if(!autofire)
		return
	var/shot_delay = laser_mode ? laser_head.fire_delay : fire_delay
	autofire.autofire_shot_delay = max(shot_delay, SSprojectiles.wait)

/datum/action/item_action/shiptest_e40_output
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "beam1"
	name = "Switch E-40 Output"
	desc = "Switch between the laser and ballistic assemblies."

/datum/action/item_action/shiptest_e40_output/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/e40/rifle = target
	if(!owner.is_holding(rifle) || rifle.fire_cd || rifle.laser_head.fire_cd)
		return FALSE
	rifle.laser_mode = !rifle.laser_mode
	rifle.apply_output_mode()
	button_icon_state = rifle.laser_mode ? "beam1" : "ammo"
	build_all_button_icons(UPDATE_BUTTON_ICON)
	rifle.balloon_alert(owner, rifle.laser_mode ? "laser output" : "ballistic output")
	playsound(rifle, SFX_FIRE_MODE_SWITCH, 50, TRUE)
	return TRUE

/datum/action/item_action/shiptest_e40_cell
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "cell"
	name = "Remove E-40 Power Cell"
	desc = "Eject the laser assembly's power cell."

/datum/action/item_action/shiptest_e40_cell/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/e40/rifle = target
	var/datum/component/shiptest_cell_socket/socket = rifle.laser_head.GetComponent(/datum/component/shiptest_cell_socket)
	. = socket.eject_battery(owner)
	if(.)
		rifle.update_appearance()

/obj/item/minigunpack/shiptest
	name = "Shiptest laser gatling gun and power pack"
	gun_type = /obj/item/gun/energy/shiptest/support/laser_gatling

/obj/item/gun/energy/shiptest/support/ion_rifle/update_overlays()
	. = ..()
	var/state = "[icon_state]_cooldown"
	if(fire_cd && icon_exists(icon, state))
		. += state

/obj/item/gun/energy/shiptest/support/ion_rifle/reset_fire_cd()
	. = ..()
	update_appearance()

/obj/item/gun/energy/shiptest/support/ion_rifle/emp_act(severity)
	return EMP_PROTECT_CONTENTS


/obj/item/gun/energy/shiptest/support/tesla_cannon/attack_self(mob/living/user)
	. = ..()
	icon = ready_to_fire ? 'icons/obj/weapons/guns/wide_guns.dmi' : initial(icon)
	update_appearance()
