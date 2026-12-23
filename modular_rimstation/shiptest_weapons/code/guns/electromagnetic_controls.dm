/obj/item/gun/energy/shiptest/zeta
	var/obj/item/modular_computer/shiptest_zeta/integrated_terminal

/obj/item/gun/energy/shiptest/zeta/Initialize(mapload, spawn_without_cell = FALSE)
	. = ..()
	integrated_terminal = new(src)
	integrated_terminal.physical = src
	add_item_action(/datum/action/item_action/shiptest_zeta_terminal)

/obj/item/gun/energy/shiptest/zeta/Destroy()
	QDEL_NULL(integrated_terminal)
	return ..()

/obj/item/modular_computer/shiptest_zeta
	name = "Zeta integrated terminal"
	has_light = FALSE
	looping_sound = FALSE
	max_capacity = 32

/obj/item/modular_computer/shiptest_zeta/ui_status(mob/user, datum/ui_state/state)
	if(!user.is_holding(physical))
		return UI_CLOSE
	return ..()

/datum/action/item_action/shiptest_zeta_terminal
	name = "Open Integrated Terminal"
	desc = "Use the SL X-45's onboard NTOS terminal."

/datum/action/item_action/shiptest_zeta_terminal/do_effect(trigger_flags)
	var/obj/item/gun/energy/shiptest/zeta/gun = target
	if(!owner.is_holding(gun) || QDELETED(gun.integrated_terminal))
		return FALSE
	gun.integrated_terminal.interact(owner)
	return TRUE

/obj/item/gun/energy/shiptest/wasp
	var/wasp_stock_deployed = FALSE

/obj/item/gun/energy/shiptest/wasp/Initialize(mapload, spawn_without_cell = FALSE)
	. = ..()
	add_item_action(/datum/action/item_action/shiptest_wasp_stock)

/obj/item/gun/energy/shiptest/wasp/update_overlays()
	. = ..()
	var/mutable_appearance/stock = mutable_appearance('modular_rimstation/shiptest_weapons/icons/electromagnetic_wasp_stock.dmi', wasp_stock_deployed ? "wasp_stock-on-attached" : "wasp_stock-attached")
	stock.pixel_w = wasp_stock_deployed ? -32 : -16
	. += stock

/obj/item/gun/energy/shiptest/wasp/proc/toggle_wasp_stock(mob/user)
	if(!user.is_holding(src))
		return FALSE
	wasp_stock_deployed = !wasp_stock_deployed
	update_weight_class(initial(w_class) + wasp_stock_deployed)
	shiptest_wielded_spread = max(0, initial(shiptest_wielded_spread) - (wasp_stock_deployed ? 5 : 0))
	shiptest_wielded_recoil = max(0, initial(shiptest_wielded_recoil) - (wasp_stock_deployed ? 2 : 0))
	shiptest_wield_delay = max(0, initial(shiptest_wield_delay) - (wasp_stock_deployed ? 0.4 SECONDS : 0))
	shiptest_grip_slowdown = initial(shiptest_grip_slowdown) + (wasp_stock_deployed ? 0.1 : 0)
	if(HAS_TRAIT(src, TRAIT_WIELDED))
		wield_shiptest_energy(src, user)
	balloon_alert(user, wasp_stock_deployed ? "stock unfolded" : "stock folded")
	update_appearance()
	return TRUE

/datum/action/item_action/shiptest_wasp_stock
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "stock"
	name = "Toggle Stock"
	desc = "Fold or unfold the Wasp's stock."

/datum/action/item_action/shiptest_wasp_stock/do_effect(trigger_flags)
	var/obj/item/gun/energy/shiptest/wasp/weapon = target
	return weapon.toggle_wasp_stock(owner)
