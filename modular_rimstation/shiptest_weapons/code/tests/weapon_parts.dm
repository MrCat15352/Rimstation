/datum/unit_test/rim_weapon_parts/proc/change_part(datum/rim_gun_build/build, mob/living/user, socket, finish = "", obj/item/source = null)
	return build.apply_action(user, "change", list("socket" = socket, "finish" = finish, "source" = source ? REF(source) : null, "revision" = build.revision()))

/datum/unit_test/rim_weapon_parts/Run()
	var/static/list/models = list(
		/obj/item/gun/ballistic/automatic/shiptest_smg/skm24,
		/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/skm44,
		/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/cm24,
		/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/chopper,
		/obj/item/gun/ballistic/automatic/shiptest_smg/skm24u/drum_mag,
		/obj/item/gun/ballistic/automatic/shiptest_smg/skm24v,
		/obj/item/gun/ballistic/automatic/shiptest_smg/mongrel,
		/obj/item/gun/ballistic/automatic/pistol,
		/obj/item/gun/energy/shiptest/e80,
	)
	for(var/gun_type in models)
		var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human/consistent)
		var/obj/item/gun/gun = allocate(gun_type)
		TEST_ASSERT(user.put_in_active_hand(gun), "Cannot hold [gun_type]")
		var/datum/rim_gun_build/build = gun.rim_build
		TEST_ASSERT_NOTNULL(build, "Missing receiver on [gun_type]")
		ADD_TRAIT(user, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_SOURCE_UNIT_TESTS)
		TEST_ASSERT_EQUAL(build.ui_status(user, build.ui_state(user)), UI_INTERACTIVE, "Cannot use held [gun_type]")
		TEST_ASSERT_EQUAL(gun.icon_state, build.model, "World sprite and preview disagree for [gun_type]")
		TEST_ASSERT(build.complete(), "Incomplete on spawn [gun_type]")
		var/list/initial_ui = build.ui_static_data(user)
		TEST_ASSERT(initial_ui["sprites"]["base"], "Missing preview for [gun_type]")
		for(var/socket in build.profile)
			for(var/finish in build.profile[socket])
				for(var/file in list(gun.icon, gun.lefthand_file, gun.righthand_file))
					TEST_ASSERT(icon_exists(file, "[build.model]_[finish]"), "Missing [finish] on [gun_type] in [file]")
		var/obj/item/feed = build.mounted("feed")
		var/obj/item/ammo_casing/chamber = gun.chambered
		var/previous_spread = gun.spread
		var/previous_delay = gun.fire_delay
		if(build.cell_socket)
			TEST_ASSERT(change_part(build, user, "feed", "cellAlt"), "Housing change [gun_type]")
		else
			TEST_ASSERT(!change_part(build, user, "feed", "drum"), "Cosmetic drum accepted for [gun_type]")
			TEST_ASSERT(!change_part(build, user, "feed"), "UI removed magazine for [gun_type]")
		TEST_ASSERT_EQUAL(build.mounted("feed"), feed, "Swapping trim replaced the feed")
		TEST_ASSERT_EQUAL(gun.chambered, chamber, "Swapping trim changed the chamber")
		TEST_ASSERT_EQUAL(gun.spread, previous_spread, "Cosmetic trim changed spread")
		TEST_ASSERT_EQUAL(gun.fire_delay, previous_delay, "Cosmetic trim changed fire delay")
		var/initial_build = build.revision()
		for(var/socket in build.required)
			if(socket == "feed" && !build.cell_socket)
				var/obj/item/gun/ballistic/rifle = gun
				rifle.eject_magazine(user, FALSE)
				TEST_ASSERT(!build.complete() && !gun.can_shoot(), "[gun_type] can shoot without a magazine")
				TEST_ASSERT(!change_part(build, user, "feed", build.style("feed", feed), feed), "Inserted magazine via UI")
				TEST_ASSERT(rifle.insert_magazine(user, feed, FALSE), "Failed to reload [gun_type]")
				continue
			var/obj/item/part = build.mounted(socket)
			TEST_ASSERT(change_part(build, user, socket), "Unable to remove [socket] from [gun_type]")
			TEST_ASSERT(!build.complete() && !gun.can_shoot(), "[gun_type] can fire without [socket]")
			TEST_ASSERT(!gun.process_fire(user, user), "Direct shot bypassed the missing [socket]")
			gun.firing_burst = TRUE
			TEST_ASSERT(!gun.process_burst(user, user), "Queued shot bypassed the missing [socket]")
			TEST_ASSERT(!gun.firing_burst, "Burst was not cancelled")
			TEST_ASSERT(!build.apply_action(user, "strip", list("revision" = initial_build)), "Stale UI accepted")
			TEST_ASSERT(change_part(build, user, socket, build.style(socket, part), part), "Reinstall [gun_type] [socket]")
			TEST_ASSERT(build.complete(), "Lost [socket] on [gun_type]")
		TEST_ASSERT(build.apply_action(user, "strip", list("revision" = build.revision())), "Full strip [gun_type]")
		TEST_ASSERT(!length(build.parts), "Parts left inside [gun_type]")
		TEST_ASSERT_EQUAL(build.mounted("feed"), build.cell_socket ? null : feed, "Unexpected feed change on strip [gun_type]")
		TEST_ASSERT(build.apply_action(user, "assemble", list("revision" = build.revision())), "Failed to reassemble [gun_type]")
		TEST_ASSERT_EQUAL(build.revision(), initial_build, "Item identity or trim changed on reassembly")
		user.dropItemToGround(gun, TRUE)
		TEST_ASSERT_EQUAL(build.ui_status(user, build.ui_state(user)), UI_CLOSE, "Dropped gun UI still interactive")
		TEST_ASSERT(!change_part(build, user, "feed"), "Remote change allowed")
	var/obj/item/gun/unrelated = allocate(/obj/item/gun/ballistic/automatic/pistol/deagle)
	TEST_ASSERT_NULL(unrelated.rim_build, "Other pistol descendants must not opt in")

/datum/unit_test/rim_weapon_parts/attachments/Run()
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human/consistent)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/gun = allocate(/obj/item/gun/ballistic/automatic/shiptest_smg/skm24)
	var/obj/item/storage/box/rim_gun_parts/kit = allocate(/obj/item/storage/box/rim_gun_parts)
	user.put_in_active_hand(gun)
	user.put_in_inactive_hand(kit)
	var/datum/rim_gun_build/build = gun.rim_build
	var/list/inventory = build.inventory(user)
	var/list/stocks = build.candidates("stock", user, inventory)
	var/obj/item/part = stocks["skeleton"]
	var/obj/item/old_stock = build.mounted("stock")
	TEST_ASSERT_NOTNULL(part, "Missing replacement stock in kit")
	TEST_ASSERT(!change_part(build, user, "stock", "polymer", part), "Forged item selection accepted")
	TEST_ASSERT(change_part(build, user, "stock", "skeleton", part), "Failed kit transfer")
	TEST_ASSERT_EQUAL(part.loc, gun, "New stock is not inside the receiver")
	TEST_ASSERT_EQUAL(old_stock.loc, user.loc, "With both hands full the old stock should land at the user's feet")
	TEST_ASSERT("skm_skeleton" in build.last_layers, "Missing replacement layer")
	TEST_ASSERT(!("skm_factory" in build.last_layers), "Old stock still present")
	for(var/hand in list(gun.lefthand_file, gun.righthand_file))
		var/list/layers = gun.worn_overlays(mutable_appearance(hand, gun.inhand_icon_state), TRUE, hand)
		var/count = 0
		for(var/mutable_appearance/layer as anything in layers)
			TEST_ASSERT(layer.icon_state != "skm_factory", "Original stock still visible in [hand]")
			if(layer.icon_state == "skm_skeleton" && layer.icon == hand)
				count++
		TEST_ASSERT_EQUAL(count, 1, "Wrong number of replacement stocks in [hand]")
	user.dropItemToGround(kit, TRUE)
	var/obj/item/shiptest_accessory/long_scope/sight = allocate(/obj/item/shiptest_accessory/long_scope)
	user.put_in_inactive_hand(sight)
	var/datum/component/scope/scope = gun.GetComponent(/datum/component/scope)
	var/previous_range = scope.offset_tiles
	TEST_ASSERT_EQUAL(sight.attempt_attachment(sight, user, gun, list()), ITEM_INTERACT_BLOCKING, "Scope bypassed UI")
	TEST_ASSERT(user.is_holding(sight), "Rejected scope was lost")
	TEST_ASSERT(change_part(build, user, "optic", "long", sight), "Cannot mount optic")
	TEST_ASSERT_EQUAL(scope.offset_tiles, sight.scope_range, "Optic did not change view")
	TEST_ASSERT(change_part(build, user, "optic"), "Cannot remove optic")
	TEST_ASSERT(user.is_holding(sight), "Scope did not return to the free hand")
	TEST_ASSERT_EQUAL(scope.offset_tiles, previous_range, "Old view was not restored")
	user.dropItemToGround(sight, TRUE)
	var/obj/item/flashlight/seclite/light = allocate(/obj/item/flashlight/seclite)
	user.put_in_inactive_hand(light)
	TEST_ASSERT(SEND_SIGNAL(gun, COMSIG_ATOM_ATTACKBY, light, user, list()) & COMPONENT_NO_AFTERATTACK, "Light bypassed UI")
	TEST_ASSERT(change_part(build, user, "rail", "light", light), "Cannot add light")
	TEST_ASSERT(change_part(build, user, "barrel"), "Cannot remove barrel with light")
	TEST_ASSERT_NULL(build.mounted("rail"), "Orphaned light")
	TEST_ASSERT(user.is_holding(light), "Light lost after removing the barrel")
	TEST_ASSERT(!change_part(build, user, "rail", "light", light), "Reattached without mount")

/datum/unit_test/rim_weapon_parts/native_controls/Run()
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human/consistent)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/skm24v/carbine = allocate(/obj/item/gun/ballistic/automatic/shiptest_smg/skm24v)
	var/obj/item/storage/box/rim_gun_parts/kit = allocate(/obj/item/storage/box/rim_gun_parts)
	user.put_in_active_hand(carbine)
	user.put_in_inactive_hand(kit)
	var/datum/rim_gun_build/build = carbine.rim_build
	TEST_ASSERT(carbine.toggle_folding_stock(user), "Cannot unfold stock")
	var/spread = carbine.wielded_spread
	var/recoil = carbine.wielded_recoil
	var/list/options = build.candidates("stock", user, build.inventory(user))
	TEST_ASSERT(change_part(build, user, "stock", "polymer", options["polymer"]), "Cannot replace unfolded stock")
	TEST_ASSERT(carbine.stock_extended && spread == carbine.wielded_spread && recoil == carbine.wielded_recoil, "Cosmetic swap changed handling")
	TEST_ASSERT(carbine.toggle_folding_stock(user), "Cannot fold new stock")
	TEST_ASSERT("skm_carbine_polymer_folded" in build.last_layers, "Folded stock sprite is missing")
	user.dropItemToGround(carbine, TRUE)
	user.dropItemToGround(kit, TRUE)

	var/obj/item/gun/ballistic/automatic/pistol/suppressed/pistol = allocate(/obj/item/gun/ballistic/automatic/pistol/suppressed)
	user.put_in_active_hand(pistol)
	build = pistol.rim_build
	var/obj/item/suppressor/silencer = pistol.suppressor
	TEST_ASSERT_EQUAL(build.mounted("rail"), silencer, "Factory suppressor not recognized")
	var/ammo = pistol.get_ammo()
	TEST_ASSERT(change_part(build, user, "barrel"), "Cannot remove suppressed barrel")
	TEST_ASSERT(!pistol.suppressed && !pistol.suppressor, "Suppressor remained active")
	TEST_ASSERT(user.is_holding(silencer), "Suppressor did not return to user")
	TEST_ASSERT_EQUAL(pistol.item_interaction(user, silencer, list()), ITEM_INTERACT_BLOCKING, "Suppressor bypassed UI")
	TEST_ASSERT(build.apply_action(user, "assemble", list("revision" = build.revision())), "Cannot restore suppressed pistol")
	TEST_ASSERT(pistol.suppressed && pistol.suppressor == silencer, "Suppressor was not restored")
	TEST_ASSERT_EQUAL(pistol.get_ammo(), ammo, "Pistol ammo changed")
	user.dropItemToGround(pistol, TRUE)

	var/obj/item/gun/energy/shiptest/e80/rifle = allocate(/obj/item/gun/energy/shiptest/e80)
	user.put_in_active_hand(rifle)
	build = rifle.rim_build
	var/obj/item/stock_parts/power_store/cell/battery = rifle.cell
	battery.use(100, force = TRUE)
	var/charge = battery.charge
	TEST_ASSERT(build.apply_action(user, "strip", list("revision" = build.revision())), "Cannot strip E-80")
	battery.forceMove(run_loc_floor_top_right)
	TEST_ASSERT(!build.apply_action(user, "assemble", list("revision" = build.revision())), "Remote battery recovered")
	TEST_ASSERT(!length(build.parts) && !rifle.cell, "Missing battery caused partial assembly")
	battery.forceMove(user.loc)
	TEST_ASSERT(build.apply_action(user, "assemble", list("revision" = build.revision())), "Cannot reassemble E-80")
	TEST_ASSERT(rifle.cell == battery && battery.charge == charge && rifle.can_shoot(), "Battery replaced, recharged or inoperable")

/datum/unit_test/rim_weapon_parts/hud/Run()
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human/consistent)
	var/obj/item/gun/energy/shiptest/e80/rifle = allocate(/obj/item/gun/energy/shiptest/e80)
	var/datum/component/ammo_hud/counter = rifle.GetComponent(/datum/component/ammo_hud)
	var/atom/movable/screen/ammo_counter/display = allocate(/atom/movable/screen/ammo_counter)
	user.put_in_active_hand(rifle)
	counter.hud = display
	counter.update_hud()
	TEST_ASSERT(display.maptext, "Missing initial E-80 charge")
	TEST_ASSERT(change_part(rifle.rim_build, user, "feed"), "Cannot remove E-80 battery")
	TEST_ASSERT(!display.maptext, "Stale charge after battery removal")
	user.dropItemToGround(rifle, TRUE)
	user.put_in_active_hand(rifle)
	// A headless test human has no client HUD. Supply the real screen object.
	counter.hud = display
	counter.update_hud()
	TEST_ASSERT_EQUAL(display.icon_state, "eammo_counter_empty", "Empty E-80 did not clear the HUD")
	TEST_ASSERT(rifle.rim_build.apply_action(user, "assemble", list("revision" = rifle.rim_build.revision())), "Failed to restore power")
	TEST_ASSERT(display.maptext, "Charge not refreshed after battery insertion")
	user.dropItemToGround(rifle, TRUE)
	var/obj/item/gun/ctf = allocate(/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/shiptest_ctf)
	TEST_ASSERT(user.put_in_active_hand(ctf), "Cannot pick up CTF gun")
	TEST_ASSERT(!user.throw_item(run_loc_floor_top_right), "A DROPDEL weapon was thrown after deletion")
	TEST_ASSERT(QDELETED(ctf), "CTF drop behaviour was lost")

/datum/unit_test/rim_weapon_parts/paint/Run()
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human/consistent)
	ADD_TRAIT(user, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_SOURCE_UNIT_TESTS)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/gun = allocate(/obj/item/gun/ballistic/automatic/shiptest_smg/skm24)
	var/obj/item/storage/box/rim_gun_parts/kit = allocate(/obj/item/storage/box/rim_gun_parts)
	var/obj/item/ammo_box/magazine/shiptest_field/skm_762_40/drum/drum = locate() in kit
	var/obj/item/toy/crayon/spraycan/can = locate() in kit
	TEST_ASSERT_NOTNULL(drum, "Missing drum")
	TEST_ASSERT_NOTNULL(can, "Missing spray can")
	TEST_ASSERT(locate(/obj/item/shiptest_accessory/long_scope) in kit, "Missing long optic")
	var/obj/item/storage/box/rim_gun_parts/pm/pistol_kit = allocate(/obj/item/storage/box/rim_gun_parts/pm)
	var/obj/item/storage/box/rim_gun_parts/e80/laser_kit = allocate(/obj/item/storage/box/rim_gun_parts/e80)
	TEST_ASSERT(locate(/obj/item/suppressor) in pistol_kit, "Missing pistol suppressor")
	TEST_ASSERT(locate(/obj/item/ammo_box/magazine/m9mm) in pistol_kit, "Missing pistol magazine")
	TEST_ASSERT(locate(/obj/item/shiptest_accessory/scope) in laser_kit, "Missing E-80 optic")
	for(var/obj/item/storage/box/rim_gun_parts/box as anything in list(kit, pistol_kit, laser_kit))
		TEST_ASSERT(locate(/obj/item/toy/crayon/spraycan) in box, "[box] has no paint")
		TEST_ASSERT(length(box.contents) <= box.atom_storage.max_slots, "Overfilled [box]")
	var/datum/rim_gun_build/build = gun.rim_build
	user.put_in_inactive_hand(gun)
	TEST_ASSERT_EQUAL(build.ui_status(user, build.ui_state(user)), UI_INTERACTIVE, "Off-hand gun UI closed")
	var/obj/item/ammo_box/magazine/original = gun.magazine
	gun.eject_magazine(user, FALSE)
	user.dropItemToGround(original, TRUE)
	kit.atom_storage.remove_single(user, drum, user.loc, silent = TRUE)
	user.put_in_active_hand(drum)
	TEST_ASSERT(gun.insert_magazine(user, drum, FALSE), "Cannot insert drum")
	TEST_ASSERT_EQUAL(build.style("feed"), "drum", "Loading a drum did not change the sprite")
	kit.atom_storage.remove_single(user, can, user.loc, silent = TRUE)
	user.put_in_active_hand(can)
	can.set_painting_tool_color("#33aaff")
	var/charges = can.charges_left
	var/list/request = list("revision" = build.revision(), "socket" = "feed", "source" = REF(can), "color" = "#33aaff")
	TEST_ASSERT(!build.apply_action(user, "paint", request), "Capped spray can used")
	can.is_capped = FALSE
	request["color"] = "#112233"
	TEST_ASSERT(!build.apply_action(user, "paint", request), "Client spoofed paint colour")
	request["color"] = "#33aaff"
	TEST_ASSERT(build.apply_action(user, "paint", request), "Cannot paint mounted drum")
	TEST_ASSERT(!build.apply_action(user, "paint", request), "Stale paint request accepted")
	TEST_ASSERT_EQUAL(can.charges_left, charges - 1, "Wrong amount of paint consumed")
	var/list/data = build.ui_data(user)
	TEST_ASSERT(compare_list(data["matrices"]["#33aaff"], build.paint_matrix("#33aaff")), "Preview has different paint than gun")
	TEST_ASSERT_EQUAL(data["magazine"]["capacity"], 75, "UI displayed wrong magazine")
	TEST_ASSERT_EQUAL(data["colors"]["feed"], "#33aaff", "Missing preview colour")
	var/mutable_appearance/drum_layer = build.last_layers["skm_drum"]
	TEST_ASSERT(islist(drum.color) && compare_list(drum_layer.color, drum.color), "World sprite was not repainted")
	for(var/hand in list(gun.lefthand_file, gun.righthand_file))
		var/painted = FALSE
		for(var/mutable_appearance/layer as anything in gun.worn_overlays(mutable_appearance(hand, gun.inhand_icon_state), TRUE, hand))
			if(layer.icon_state == "skm_drum" && compare_list(layer.color, drum.color))
				painted = TRUE
		TEST_ASSERT(painted, "Missing painted drum in [hand]")
	request["revision"] = build.revision()
	request["socket"] = "base"
	TEST_ASSERT(build.apply_action(user, "paint", request), "Cannot paint receiver")
	for(var/hex in list("#ffffff", "#000000"))
		request["color"] = hex
		can.set_painting_tool_color(hex)
		request["revision"] = build.revision()
		request["socket"] = "grip"
		TEST_ASSERT(build.apply_action(user, "paint", request), "Cannot use [hex] paint")
		TEST_ASSERT_EQUAL(build.tint(build.mounted("grip")), hex, "Lost [hex] on grip")
	can.set_painting_tool_color("#33aaff")
	request["color"] = "#33aaff"
	request["socket"] = "stock"
	request["revision"] = build.revision()
	TEST_ASSERT(build.apply_action(user, "paint", request), "Cannot paint furniture")
	var/obj/item/stock = build.mounted("stock")
	TEST_ASSERT(change_part(build, user, "stock"), "Cannot remove painted furniture")
	TEST_ASSERT(stock.loc == user.loc && build.tint(stock) == "#33aaff", "Painted stock lost on removal")
	user.dropItemToGround(can, TRUE)
	request["revision"] = build.revision()
	request["socket"] = "bolt"
	TEST_ASSERT(!build.apply_action(user, "paint", request), "Sprayed without a held can")
	gun.eject_magazine(user, FALSE)
	TEST_ASSERT(user.is_holding(drum) && build.tint(drum) == "#33aaff", "Lost drum or paint on ejection")
	TEST_ASSERT_EQUAL(drum.icon_state, "skm_drum-1", "Ejection changed drum artwork")
	TEST_ASSERT_EQUAL(drum.max_ammo, 75, "Drum lost its capacity")
	TEST_ASSERT(!("skm_drum" in build.last_layers), "Ejected drum is still visible")
	user.dropItemToGround(drum, TRUE)
	user.put_in_active_hand(original)
	TEST_ASSERT(gun.insert_magazine(user, original, FALSE), "Cannot reload ordinary magazine")
	TEST_ASSERT(build.style("feed") == "plain" && !build.tint(original), "Drum appearance leaked onto ordinary magazine")
