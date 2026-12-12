/obj/item/ammo_casing/shiptest/gauss
	abstract_type = /obj/item/ammo_casing/shiptest/gauss
	var/energy_cost

/obj/item/ammo_casing/shiptest/gauss/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss
	can_suppress = FALSE
	can_muzzle_flash = FALSE
	light_range = 0
	wear_rate = 0
	var/shiptest_gauss_cell
	var/list/shiptest_gauss_compatible_cells
	var/shiptest_gauss_charge_sections = 4
	var/shiptest_gauss_shot_cost

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	var/obj/item/stock_parts/power_store/cell/shiptest/battery = new shiptest_gauss_cell(src)
	AddComponent(/datum/component/shiptest_cell_socket, battery, shiptest_gauss_compatible_cells, replacement_delay = 3.5 SECONDS)
	add_item_action(/datum/action/item_action/shiptest_remove_cell)
	update_appearance()

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/get_cell(atom/movable/interface, mob/user)
	var/datum/component/shiptest_cell_socket/socket = GetComponent(/datum/component/shiptest_cell_socket)
	return socket?.battery

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/examine(mob/user)
	. = ..()
	var/obj/item/stock_parts/power_store/cell/battery = get_cell()
	. += battery ? span_notice("The cell has [round(battery.percent())]% charge remaining.") : span_notice("It has no power cell installed.")

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/stock_parts/power_store/cell/shiptest))
		var/datum/component/shiptest_cell_socket/socket = GetComponent(/datum/component/shiptest_cell_socket)
		return socket.insert_battery(user, tool)
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/screwdriver_act(mob/living/user, obj/item/tool)
	if(!user.is_holding(src))
		return ..()
	var/datum/component/shiptest_cell_socket/socket = GetComponent(/datum/component/shiptest_cell_socket)
	var/obj/item/stock_parts/power_store/cell/battery = socket?.battery
	if(!battery)
		return ..()
	if(tool.use_tool(src, user, 1.5 SECONDS) && socket.battery == battery)
		socket.eject_battery(user)
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/can_shoot()
	var/obj/item/ammo_casing/shiptest/gauss/round = chambered
	if(!istype(round) || !round.loaded_projectile)
		return FALSE
	var/obj/item/stock_parts/power_store/cell/battery = get_cell()
	return battery && battery.charge >= round.energy_cost && ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(!can_shoot())
		return NONE
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/before_firing(atom/target, mob/living/user)
	var/obj/item/ammo_casing/shiptest/gauss/round = chambered
	shiptest_gauss_shot_cost = round.energy_cost
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	var/obj/item/stock_parts/power_store/cell/battery = get_cell()
	battery?.use(shiptest_gauss_shot_cost)
	shiptest_gauss_shot_cost = 0
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/update_overlays()
	. = ..()
	var/obj/item/stock_parts/power_store/cell/battery = get_cell()
	if(!battery)
		return
	if(icon_exists(icon, "[icon_state]_cell"))
		. += "[icon_state]_cell"
	var/ratio = CEILING(clamp(battery.charge / battery.maxcharge, 0, 1) * shiptest_gauss_charge_sections, 1)
	var/state = ratio ? "[icon_state]_charge[ratio]" : "[icon_state]_cellempty"
	if(icon_exists(icon, state))
		. += state
	else if(ratio && icon_exists(icon, "[icon_state]_charge"))
		for(var/section in 0 to (ratio - 1))
			var/mutable_appearance/indicator = mutable_appearance(icon, "[icon_state]_charge")
			indicator.pixel_w = ammo_x_offset * section
			indicator.pixel_z = ammo_y_offset * section
			. += indicator

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/atelier
	var/railgun_winding_up = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/atelier/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	var/datum/component/gun_safety/shiptest/safety = GetComponent(/datum/component/gun_safety/shiptest)
	if(!user || safety?.safety_currently_on || fire_cd || railgun_winding_up || !can_shoot())
		return NONE
	if(!HAS_TRAIT(src, TRAIT_WIELDED) || wield_timer)
		balloon_alert(user, "steady the railgun first!")
		return NONE
	railgun_winding_up = TRUE
	var/charged = do_after(user, 2.5 SECONDS, target = src)
	railgun_winding_up = FALSE
	if(!charged || !user.is_holding(src) || !HAS_TRAIT(src, TRAIT_WIELDED) || QDELETED(target))
		return NONE
	return ..()
