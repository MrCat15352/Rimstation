// Include only in a temporary CIBUILDING .dme after the main includes.
/datum/unit_test/shiptest_inventory_probe
	var/mob/living/carbon/human/first
	var/mob/living/carbon/human/second
	var/regex/excluded
	var/list/fields

/datum/unit_test/shiptest_inventory_probe/Run()
	excluded = regex("explos|rocket|bursting|grenade|flame|incend|incen|plasma|fireball|meteor|bomb|devast|inferno|hellfire|frag|shrapnel|shockwave|beam_rifle|pulse|teleport|wormhole|mindflayer|xray|tesla|immolate|gravity|buster|burn|vortex|blackhole", "i")
	fields = splittext("name icon icon_state base_icon_state inhand_icon_state worn_icon_state worn_icon lefthand_file righthand_file inhand_x_dimension inhand_y_dimension worn_x_dimension worn_y_dimension pixel_x pixel_y pixel_w pixel_z w_class slot_flags action_slots weapon_weight fire_delay burst_delay burst_size burst_fire_selection spread recoil min_recoil wielded_spread wielded_recoil shiptest_wielded_spread shiptest_wielded_recoil fire_sound suppressed_sound dry_fire_sound load_sound eject_sound rack_sound can_muzzle_flash light_range mag_display mag_display_ammo empty_indicator special_mags show_bolt_icon internal_magazine bolt_type bolt_locked spawnwithmagazine accepted_magazine_type spawn_magazine_type cell_type charge_sections select charge maxcharge e_cost delay select_name damage damage_type armour_penetration speed range projectile_type pellets max_ammo caliber ammo_type can_suppress dead_cell can_select shiptest_manual_wielded_spread shiptest_manual_wielded_recoil shiptest_manual_requires_grip requires_field_grip shiptest_wield_required shiptest_fixed_cell fire_mode_switch_sound load_empty_sound eject_empty_sound rack_delay bolt_drop_sound shiptest_manual_wield_delay wield_delay shiptest_wield_delay muzzle_flash_color hitsound stamina ricochets_max", " ")
	first = allocate(/mob/living/carbon/human/consistent)
	second = allocate(/mob/living/carbon/human/consistent)
	first.equip_to_slot_if_possible(allocate(/obj/item/clothing/under/color/grey), ITEM_SLOT_ICLOTHING)
	first.equip_to_slot_if_possible(allocate(/obj/item/clothing/suit/armor/vest), ITEM_SLOT_OCLOTHING)
	var/list/report = list()
	for(var/entry in json_decode(file2text("data/weapon_audit/types.json")))
		var/datum/path = text2path(entry)
		if(!path)
			continue
		var/list/row = list("parent" = "[path::parent_type]", "abstract" = path::abstract_type == path)
		report[entry] = row
		if(!ispath(path, /obj))
			continue
		var/obj/prototype = path
		row["icon"] = "[prototype::icon]"
		row["icon_state"] = prototype::icon_state
		if(row["abstract"] || !ispath(path, /obj/item) && !ispath(path, /obj/projectile))
			continue
		try
			probe_item(path, row)
		catch(var/exception/error)
			Fail("[path] [error.file]:[error.line] [error.name]")
		CHECK_TICK
	text2file(json_encode(report), "data/weapon_audit/snapshot.json")

/datum/unit_test/shiptest_inventory_probe/proc/probe_item(path, list/row)
	var/obj/sample
	var/datum/hallucination/stray_bullet/vision
	if(ispath(path, /obj/item/gun/energy/minigun))
		var/obj/item/minigunpack/shiptest/pack = new(run_loc_floor_bottom_left)
		sample = pack.gun
		row["mounted_in"] = "[pack.type]"
	else if(ispath(path, /obj/projectile/hallucination))
		vision = new(allocate(/mob/living/carbon/human/consistent))
		sample = new path(run_loc_floor_bottom_left, vision)
	else
		sample = new path(run_loc_floor_bottom_left)
	if(QDELETED(sample))
		row["transformed"] = TRUE
		return
	sample.update_appearance()
	row["created"] = TRUE
	for(var/field in fields)
		if(!(field in sample.vars))
			continue
		var/value = sample.vars[field]
		if(isnull(value) || islist(value))
			continue
		row[field] = isnum(value) ? value : "[value]"
	if(istype(sample, /obj/item/ammo_box/magazine))
		var/obj/item/ammo_box/magazine/box = sample
		row["count"] = box.ammo_count(FALSE)
	if(isgun(sample))
		var/obj/item/gun/gun = sample
		var/list/actions = list()
		for(var/datum/action/action as anything in gun.actions)
			actions += "[action.type]"
		row["actions"] = actions
		var/list/parts = list()
		for(var/mutable_appearance/part as anything in gun.overlays)
			parts += list(list("[part.icon]", part.icon_state, part.pixel_w, part.pixel_z, part.pixel_x, part.pixel_y))
		row["layers"] = parts
		row["auto"] = !!gun.GetComponent(/datum/component/automatic_fire)
		if(istype(gun, /obj/item/gun/ballistic))
			var/obj/item/gun/ballistic/ballistic = gun
			row["count"] = ballistic.shiptest_live_rounds()
			row["shared_chamber"] = !!(ballistic.chambered && ballistic.magazine && (ballistic.chambered in ballistic.magazine.stored_ammo))
			row["magazine"] = "[ballistic.magazine?.type]"
			row["max_ammo"] = ballistic.magazine?.max_ammo
		if(istype(gun, /obj/item/gun/energy))
			var/obj/item/gun/energy/energy = gun
			row["charge"] = energy.cell?.charge
			row["maxcharge"] = energy.cell?.maxcharge
			var/list/lenses = list()
			for(var/obj/item/ammo_casing/energy/shot in energy.ammo_type)
				lenses["[shot.type]"] = shot.e_cost
			row["lenses"] = lenses
		if(istype(gun, /obj/item/gun/energy/minigun))
			check_backpack(gun, row)
		else if(gun.shiptest_controls)
			check_hands(gun, row)
	qdel(sample)
	row["deleted"] = QDELETED(sample)
	qdel(vision)

/datum/unit_test/shiptest_inventory_probe/proc/check_hands(obj/item/gun/gun, list/row)
	for(var/hand in 1 to 2)
		first.swap_hand(hand)
		if(!first.put_in_hand(gun, hand, forced = TRUE))
			Fail("[gun.type] unable to equip in hand [hand]")
			return
		row["hand[hand]"] = TRUE
		for(var/datum/action/action as anything in gun.actions)
			if(action.owner && action.owner != first)
				Fail("[gun.type] wrong owner [action.type]")
		first.swap_hand()
		for(var/datum/action/action as anything in gun.actions)
			if(action.owner)
				Fail("[gun.type] inactive hand retained [action.type]")
		first.swap_hand(hand)
		first.dropItemToGround(gun, TRUE)
		if(QDELETED(gun))
			row["dropdel"] = TRUE
			if(hand == 1)
				var/obj/item/gun/other = new gun.type(run_loc_floor_bottom_left)
				first.swap_hand(2)
				row["hand2"] = !!first.put_in_hand(other, 2, forced = TRUE)
				first.dropItemToGround(other, TRUE)
				qdel(other)
			return
	for(var/slot in list(ITEM_SLOT_BELT, ITEM_SLOT_BACK, ITEM_SLOT_SUITSTORE))
		if(!(gun.slot_flags & slot))
			continue
		row["equip[slot]"] = !!first.equip_to_slot_if_possible(gun, slot)
		for(var/datum/action/action as anything in gun.actions)
			if(action.owner)
				Fail("[gun.type] equipped slot retained [action.type]")
		first.dropItemToGround(gun, TRUE)
	row["second_holder"] = !!second.put_in_active_hand(gun, TRUE)
	for(var/datum/action/action as anything in gun.actions)
		if(action.owner && action.owner != second)
			Fail("[gun.type] stale owner [action.type]")
		if(istype(action, /datum/action/item_action/shiptest_rate) || istype(action, /datum/action/item_action/toggle_firemode/shiptest))
			var/count = istype(action, /datum/action/item_action/shiptest_swiss_selector) ? 4 : 2
			var/list/rates = list()
			for(var/i in 1 to count)
				if(!action.Trigger(second))
					Fail("[gun.type] unable to switch [action.type]")
					break
				rates += action.button_icon_state
			row["rate_cycle"] = jointext(rates, " ")
		if(istype(action, /datum/action/item_action/shiptest_energy_ammunition))
			var/obj/item/gun/energy/beam = gun
			var/list/modes = list()
			for(var/i in 1 to length(beam.ammo_type))
				if(!action.Trigger(second))
					Fail("[gun.type] unable to select energy mode")
					break
				modes += action.button_icon_state
			row["beam_cycle"] = jointext(modes, " ")
	var/datum/action/item_action/shiptest_eject/eject = locate() in gun.actions
	if(eject?.owner)
		var/obj/item/gun/ballistic/weapon = gun
		var/obj/item/ammo_box/magazine/feed = weapon.magazine
		row["mag_cycle"] = !!(eject.Trigger(second) && second.is_holding(feed) && weapon.insert_magazine(second, feed) && eject.owner == second)
		if(!row["mag_cycle"])
			Fail("[gun.type] cannot reinsert its own magazine")
	if(istype(gun, /obj/item/gun/ballistic))
		var/obj/item/gun/ballistic/weapon = gun
		if(!weapon.magazine && ispath(weapon.spawn_magazine_type, /obj/item/ammo_box/magazine) && !weapon.internal_magazine)
			var/obj/item/ammo_box/magazine/refill = new weapon.spawn_magazine_type(run_loc_floor_bottom_left)
			row["insert"] = !!(second.put_in_inactive_hand(refill) && weapon.insert_magazine(second, refill))
			if(!row["insert"])
				qdel(refill)
				Fail("[gun.type] rejected its spawn magazine")
		if(weapon.magazine && !weapon.shiptest_live_rounds())
			var/obj/item/ammo_box/magazine/mag = weapon.magazine
			if(istype(mag, /obj/item/ammo_box/magazine/internal/cylinder))
				mag.top_off()
				row["load_round"] = !!mag.ammo_count(FALSE)
			else if(mag.start_empty && ispath(mag.ammo_type, /obj/item/ammo_casing))
				var/obj/item/ammo_casing/round_to_load = new mag.ammo_type(run_loc_floor_bottom_left)
				row["load_round"] = !!mag.give_round(round_to_load)
				if(!row["load_round"])
					qdel(round_to_load)
		if(weapon.magazine && !weapon.chambered && weapon.shiptest_live_rounds())
			if(istype(weapon.magazine, /obj/item/ammo_box/magazine/internal/cylinder))
				// A single round may be several chambers away.
				for(var/i in 1 to weapon.magazine.max_ammo)
					weapon.chamber_round()
					if(weapon.chambered)
						break
			else
				weapon.drop_bolt(second)
	if(istype(gun, /obj/item/gun/energy))
		var/obj/item/gun/energy/laser = gun
		if(laser.cell && laser.dead_cell && !laser.cell.charge)
			laser.cell.give(laser.cell.maxcharge)
			laser.recharge_newshot(TRUE)
			row["recharged"] = !!laser.can_shoot()
	var/obj/item/clothing/suit/vest
	if(istype(gun.pin, /obj/item/firing_pin/tag))
		var/team_vest = istype(gun.pin, /obj/item/firing_pin/tag/blue) ? /obj/item/clothing/suit/bluetag : /obj/item/clothing/suit/redtag
		vest = new team_vest(run_loc_floor_bottom_left)
		if(!second.equip_to_slot_if_possible(vest, ITEM_SLOT_OCLOTHING))
			Fail("Cannot equip [team_vest] for [gun.type]")
	check_firing(gun, row)
	if(vest)
		second.dropItemToGround(vest, TRUE)
		qdel(vest)
	if(QDELETED(gun))
		return
	second.dropItemToGround(gun, TRUE)
	for(var/datum/action/action as anything in gun.actions)
		if(action.owner)
			Fail("[gun.type] dropped weapon retained [action.type]")

// Test the real fire path in the unit test room. Do not fire explosives, area
// effects or special tools in the shared test fixture. Record refusals separately.
/datum/unit_test/shiptest_inventory_probe/proc/check_firing(obj/item/gun/gun, list/row)
	if(!gun.can_shoot() || !gun.chambered || !second.is_holding(gun))
		return
	var/datum/component/gun_safety/safety = gun.GetComponent(/datum/component/gun_safety)
	if(safety?.safety_currently_on)
		safety.toggle_safety_action.Trigger(second)
	var/datum/action/item_action/shiptest_cock_hammer/hammer = locate() in gun.actions
	if(hammer)
		hammer.Trigger(second)
	var/datum/action/item_action/shiptest_rate/rate = locate() in gun.actions
	var/datum/action/item_action/toggle_firemode/shiptest/burst = locate() in gun.actions
	var/datum/action/item_action/shiptest_energy_ammunition/beam = locate() in gun.actions
	var/datum/action/selector = rate || burst
	var/obj/item/gun/energy/energy = istype(gun, /obj/item/gun/energy) ? gun : null
	var/obj/item/gun/ballistic/ballistic = istype(gun, /obj/item/gun/ballistic) ? gun : null
	if(!energy && !ballistic)
		return
	var/datum/component/two_handed/grip = gun.GetComponent(/datum/component/two_handed)
	var/atelier = istype(gun, /obj/item/gun/ballistic/automatic/shiptest_smg/gauss/atelier)
	if(istype(gun, /obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer))
		var/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/blaster = gun
		grip.wield(second)
		row["wielded"] = !!HAS_TRAIT(gun, TRAIT_WIELDED)
		var/initial_count = blaster.shiptest_live_rounds()
		blaster.spend_blank()
		row["fired"] = list("assisted-blank" = initial_count - blaster.shiptest_live_rounds())
		return
	if(grip && (atelier || row["requires_field_grip"] || row["shiptest_manual_requires_grip"] || row["shiptest_wield_required"]))
		grip.wield(second)
		row["wielded"] = !!HAS_TRAIT(gun, TRAIT_WIELDED)
		if(atelier)
			sleep(2 SECONDS)
	if(ballistic)
		ballistic.can_misfire = FALSE
	if(istype(gun, /obj/item/gun/ballistic/automatic/shiptest_smg/e40))
		var/obj/item/gun/ballistic/automatic/shiptest_smg/e40/hybrid = gun
		var/start_charge = hybrid.laser_head.cell.charge
		gun.try_fire_gun(run_loc_floor_top_right, second, "")
		row["laser_cost"] = start_charge - hybrid.laser_head.cell.charge
		sleep(hybrid.laser_head.fire_delay + 3)
		var/datum/action/item_action/shiptest_e40_output/output = locate() in gun.actions
		row["output"] = !!output.Trigger(second)
	var/rates = selector ? (istype(selector, /datum/action/item_action/shiptest_swiss_selector) ? 4 : 2) : 1
	var/lenses = beam ? length(energy.ammo_type) : 1
	var/list/results = list()
	row["fired"] = results
	for(var/lens in 1 to lenses)
		if(lens > 1)
			beam.Trigger(second)
		for(var/index in 1 to rates)
			if(index > 1)
				selector.Trigger(second)
			if(energy?.cell)
				// Each selection starts fully charged, including one-shot lenses.
				energy.cell.give(energy.cell.maxcharge)
				energy.recharge_newshot(TRUE)
			var/obj/projectile/round_ready = gun.chambered?.loaded_projectile
			if(!istype(round_ready, /obj/projectile/bullet) && !istype(round_ready, /obj/projectile/beam) && !istype(round_ready, /obj/projectile/energy))
				continue
			if(excluded.Find("[round_ready.type]"))
				continue
			var/key = "[energy?.select]-[selector?.button_icon_state || gun.shiptest_rate_state()]"
			var/before = energy ? energy.cell?.charge : ballistic.shiptest_live_rounds()
			// Independent attempts. Timing is tested by shiptest_larker_burst.
			gun.fire_cd = FALSE
			gun.try_fire_gun(run_loc_floor_top_right, second, "")
			if(!QDELETED(gun) && istype(gun, /obj/item/gun/energy/laser/instakill))
				// These weapons cost zero energy. Check the successful shot's cooldown.
				row["free_shot_cooldown"] = !!gun.fire_cd
			if(gun.firing_burst)
				sleep(gun.burst_size * gun.burst_delay + 3)
			if(QDELETED(gun))
				results[key] = "consumed"
				return
			var/remaining = energy ? energy.cell?.charge : ballistic.shiptest_live_rounds()
			results[key] = before - remaining

/datum/unit_test/shiptest_inventory_probe/proc/check_backpack(obj/item/gun/energy/minigun/gun, list/row)
	var/obj/item/minigunpack/pack = gun.ammo_pack
	for(var/hand in 1 to 2)
		var/mob/living/carbon/human/user = hand == 1 ? first : second
		user.swap_hand(hand)
		if(!user.equip_to_slot_if_possible(pack, ITEM_SLOT_BACK))
			Fail("Cannot equip Shiptest minigun pack")
			return
		pack.attack_hand(user, list())
		row["hand[hand]"] = user.get_active_held_item() == gun
		if(hand == 2)
			row["second_holder"] = row["hand2"]
			var/datum/component/gun_safety/safety = gun.GetComponent(/datum/component/gun_safety)
			if(safety?.safety_currently_on)
				safety.toggle_safety_action.Trigger(user)
			var/power = pack.battery.charge
			gun.try_fire_gun(run_loc_floor_top_right, user, "")
			row["fired"] = list("pack-auto" = power - pack.battery.charge)
		user.swap_hand()
		user.swap_hand(hand)
		user.dropItemToGround(gun, TRUE)
		for(var/datum/action/action as anything in gun.actions)
			if(action.owner)
				Fail("Holstered minigun kept [action.type]")
		user.dropItemToGround(pack, TRUE)
