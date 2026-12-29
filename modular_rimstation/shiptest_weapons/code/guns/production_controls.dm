/obj/item/gun/ballistic/automatic/shiptest_smg/update_overlays()
	. = ..()
	if(rim_build)
		return
	var/bipod_overlay = bipod_user ? field_deployed_overlay : field_folded_overlay
	if(bipod_overlay)
		. += bipod_overlay
	if(field_magazine_overlay && magazine)
		var/feed_overlay = "[icon_state]_mag_[magazine.base_icon_state]"
		if(icon_exists(icon, feed_overlay))
			. += feed_overlay
		if(field_magazine_capacity_overlay)
			var/fill_percent = magazine.ammo_count() * 100 / magazine.max_ammo
			for(var/threshold in list(100, 80, 60, 40))
				var/capacity_overlay = "[feed_overlay]_[threshold]"
				if(fill_percent >= threshold && icon_exists(icon, capacity_overlay))
					. += capacity_overlay
					break
	if(!stock_art || (!stock_extended && stock_art == "skm-carbine-stock"))
		return
	var/icon/stock_icon = stock_icon_override
	if(!stock_icon)
		stock_icon = findtext(stock_art, "resolution") == 1 ? 'modular_rimstation/shiptest_weapons/icons/folding_stocks_wide.dmi' : 'modular_rimstation/shiptest_weapons/icons/folding_stocks.dmi'
	var/mutable_appearance/stock = mutable_appearance(stock_icon, "[stock_art][stock_extended ? "-on" : ""]-attached")
	// Offsets are the weapon socket minus the pivot on the stock sprite.
	stock.pixel_w = stock_x
	stock.pixel_z = stock_y
	. += stock

/obj/item/gun/ballistic/automatic/shiptest_smg/proc/toggle_folding_stock(mob/user)
	if(!stock_art || !user.is_holding(src))
		return FALSE
	if(rim_build && !rim_build.mounted("stock"))
		return FALSE
	stock_extended = !stock_extended
	update_weight_class(initial(w_class) + stock_extended)
	wielded_spread = max(0, initial(wielded_spread) - (stock_extended ? 5 : 0))
	wielded_recoil = max(0, initial(wielded_recoil) - (stock_extended ? 2 : 0))
	wield_delay = max(0, initial(wield_delay) - (stock_extended ? 0.4 SECONDS : 0))
	grip_slowdown = initial(grip_slowdown) + (stock_extended ? 0.1 : 0)
	if(HAS_TRAIT(src, TRAIT_WIELDED))
		if(wield_timer)
			deltimer(wield_timer)
		start_grip(src, user)
	balloon_alert(user, stock_extended ? "stock unfolded" : "stock folded")
	playsound(src, 'sound/items/weapons/empty.ogg', 100, TRUE)
	update_appearance()
	return TRUE

/datum/action/item_action/shiptest_fold_stock
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "stock"
	name = "Toggle Stock"
	desc = "Fold or unfold the weapon's stock."

/datum/action/item_action/shiptest_fold_stock/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/gun = target
	return gun.toggle_folding_stock(owner)

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/zip_pistol/give_gun_safeties()
	return

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact
	var/obj/item/storage/briefcase/current_case
	var/uncovered_icon_state
	var/uncovered_inhand_state

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	AddComponent(/datum/component/reskinable_item/shiptest_briefcase, /datum/atom_skin/shiptest_cm5c)

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!istype(tool, /obj/item/storage/briefcase))
		return ..()
	if(current_case || length(tool.contents) || !user.transferItemToLoc(tool, src))
		balloon_alert(user, "requires an empty briefcase!")
		return ITEM_INTERACT_BLOCKING
	current_case = tool
	uncovered_icon_state = base_icon_state
	uncovered_inhand_state = inhand_icon_state
	icon = current_case.icon
	base_icon_state = current_case.icon_state
	inhand_icon_state = current_case.inhand_icon_state
	lefthand_file = current_case.lefthand_file
	righthand_file = current_case.righthand_file
	name = current_case.name
	pickup_sound = current_case.pickup_sound
	drop_sound = current_case.drop_sound
	update_weight_class(WEIGHT_CLASS_BULKY)
	spread += 10
	wielded_spread += 10
	update_appearance()
	update_slot_icon()
	balloon_alert(user, "briefcase fitted")
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact/update_overlays()
	if(current_case)
		return list()
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact/end_grip(datum/source, mob/user)
	. = ..()
	if(current_case)
		spread += 10

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact/Exited(atom/movable/gone, direction)
	. = ..()
	if(!current_case || gone != current_case)
		return
	current_case = null
	if(QDELETED(src))
		return
	icon = initial(icon)
	base_icon_state = uncovered_icon_state
	inhand_icon_state = uncovered_inhand_state
	lefthand_file = initial(lefthand_file)
	righthand_file = initial(righthand_file)
	name = initial(name)
	pickup_sound = initial(pickup_sound)
	drop_sound = initial(drop_sound)
	update_weight_class(initial(w_class))
	spread -= 10
	wielded_spread = initial(wielded_spread)
	update_appearance()
	update_slot_icon()

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact/click_alt(mob/user)
	if(!current_case || !user.is_holding(src))
		return ..()
	var/obj/item/storage/briefcase/case_to_remove = current_case
	case_to_remove.forceMove(drop_location())
	user.put_in_hands(case_to_remove)
	balloon_alert(user, "briefcase removed")
	return CLICK_ACTION_SUCCESS

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar
	var/vox_enabled = TRUE
	COOLDOWN_DECLARE(vox_hailer)

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar/equipped(mob/living/user, slot)
	. = ..()
	if(vox_enabled && user.is_holding(src))
		playsound(src, 'modular_rimstation/shiptest_weapons/sound/commissar_pickup.ogg', 30, FALSE)

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar/shoot_live_shot(mob/living/user, pointblank, atom/pbtarget, message)
	. = ..()
	if(vox_enabled && prob(50))
		playsound(src, 'modular_rimstation/shiptest_weapons/sound/commissar_shot.ogg', 30, FALSE)

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar/shoot_with_empty_chamber(mob/living/user)
	. = ..()
	if(vox_enabled && prob(50))
		playsound(src, 'modular_rimstation/shiptest_weapons/sound/commissar_dry.ogg', 30, FALSE)

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar/insert_magazine(mob/user, obj/item/ammo_box/magazine/AM, display_message = TRUE)
	. = ..()
	if(. && bolt_locked)
		drop_bolt(user)
		if(vox_enabled)
			playsound(src, 'modular_rimstation/shiptest_weapons/sound/commissar_magazine.ogg', 30, FALSE)

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar/multitool_act(mob/living/user, obj/item/tool)
	vox_enabled = !vox_enabled
	balloon_alert(user, vox_enabled ? "vox enabled" : "vox disabled")
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar/click_alt(mob/user)
	if(!vox_enabled || !COOLDOWN_FINISHED(src, vox_hailer))
		return ..()
	COOLDOWN_START(src, vox_hailer, 20 SECONDS)
	user.audible_message(span_warning("DON'T TURN AROUND!"))
	playsound(src, 'modular_rimstation/shiptest_weapons/sound/commissar_dontturnaround.ogg', 50, FALSE, extrarange = 4)
	return CLICK_ACTION_SUCCESS

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar/examine(mob/user)
	. = ..()
	. += span_notice("Alt-click to use its vox hailer. Use a multitool to switch the vox on or off.")

/obj/item/gun/ballistic/automatic/shiptest_smg/resolution/update_icon_state()
	. = ..()
	if(!magazine)
		icon_state = "[icon_state]_nomag"

/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/shiptest_cm82)

/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/update_overlays()
	. = ..()
	if(magazine)
		. += icon_state == "cm82_c" ? "cm82_c_mag" : "[icon_state]_mag_[magazine.base_icon_state]"

/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/add_bayonet_point()
	AddComponent(/datum/component/bayonet_attachable, offset_x = 46, offset_y = 18)

/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/add_seclight_point()
	AddComponent(/datum/component/seclite_attachable, light_overlay_icon = 'icons/obj/weapons/guns/flashlights.dmi', light_overlay = "flight", overlay_x = 28, overlay_y = 16)

/datum/component/reskinable_item/shiptest_briefcase/on_click_alt_reskin(datum/source, mob/user)
	SIGNAL_HANDLER
	var/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact/gun = parent
	if(gun.current_case)
		return NONE
	return ..()

/datum/atom_skin/shiptest_cm5c
	abstract_type = /datum/atom_skin/shiptest_cm5c
	change_base_icon_state = TRUE
	change_inhand_icon_state = TRUE

/datum/atom_skin/shiptest_cm5c/navy
	preview_name = "Navy"
	new_icon_state = "cm5c"

/datum/atom_skin/shiptest_cm5c/ceremonial
	preview_name = "Ceremonial"
	new_icon_state = "cm5c_c"

/datum/atom_skin/shiptest_cm82
	abstract_type = /datum/atom_skin/shiptest_cm82
	change_base_icon_state = TRUE
	change_inhand_icon_state = TRUE

/datum/atom_skin/shiptest_cm82/navy
	preview_name = "Navy"
	new_icon_state = "cm82"

/datum/atom_skin/shiptest_cm82/ceremonial
	preview_name = "Ceremonial"
	new_icon_state = "cm82_c"
