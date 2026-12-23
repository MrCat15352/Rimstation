#define SWISS_SEMI 1
#define SWISS_BURST 2
#define SWISS_AUTO 3
#define SWISS_HYBRID 4

/obj/item/gun/ballistic/automatic/shiptest_smg/swiss_cheese
	var/shiptest_swiss_mode = SWISS_SEMI

/obj/item/gun/ballistic/automatic/shiptest_smg/swiss_cheese/shiptest_rate_state()
	return shiptest_swiss_mode == SWISS_HYBRID ? "hybrid" : ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/swiss_cheese/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(shiptest_swiss_mode == SWISS_HYBRID)
		balloon_alert(user, "DMA unit inoperative!")
		return NONE
	return ..()

/obj/item/gun/ballistic/automatic/shiptest_smg/swiss_cheese/proc/cycle_swiss_mode(mob/user)
	if(!user.is_holding(src) || firing_burst)
		return FALSE
	shiptest_swiss_mode = shiptest_swiss_mode % SWISS_HYBRID + 1
	burst_fire_selection = shiptest_swiss_mode == SWISS_BURST
	burst_size = burst_fire_selection ? shiptest_burst_size : 1
	fire_delay = burst_fire_selection ? shiptest_burst_cooldown : initial(fire_delay)
	set_automatic(shiptest_swiss_mode == SWISS_AUTO)
	switch(shiptest_swiss_mode)
		if(SWISS_SEMI)
			balloon_alert(user, "matter semi-auto")
		if(SWISS_BURST)
			balloon_alert(user, "matter burst")
		if(SWISS_AUTO)
			balloon_alert(user, "matter automatic")
		if(SWISS_HYBRID)
			balloon_alert(user, "hybrid")
	playsound(src, burst_select_sound, 50, TRUE)
	return TRUE

/datum/action/item_action/shiptest_swiss_selector
	parent_type = /datum/action/item_action/shiptest_rate
	name = "Switch Swiss Cheese Mode"
	desc = "Cycle through the rifle's matter and hybrid modes."

/datum/action/item_action/shiptest_swiss_selector/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/swiss_cheese/rifle = target
	return rifle.cycle_swiss_mode(owner)

/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator
	var/obj/item/ammo_box/magazine/internal/alternate_tube
	var/using_alt_tube = FALSE

/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	alternate_tube = new spawn_magazine_type(src)

/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator/Destroy()
	QDEL_NULL(alternate_tube)
	return ..()

/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator/proc/switch_tube(mob/user)
	if(!user.is_holding(src))
		return FALSE
	var/obj/item/ammo_box/magazine/internal/old_tube = magazine
	magazine = alternate_tube
	alternate_tube = old_tube
	using_alt_tube = !using_alt_tube
	balloon_alert(user, using_alt_tube ? "switched to tube B" : "switched to tube A")
	playsound(src, load_sound, load_sound_volume, load_sound_vary)
	SEND_SIGNAL(src, COMSIG_UPDATE_AMMO_HUD)
	update_appearance()
	return TRUE

/datum/action/item_action/shiptest_negotiate_tube
	name = "Switch Tube"
	desc = "Select the other ammunition tube."

/datum/action/item_action/shiptest_negotiate_tube/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator/gun = target
	return gun.switch_tube(owner)

/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/rack(mob/user)
	. = ..()
	if(!HAS_TRAIT(src, TRAIT_WIELDED))
		SpinAnimation(7, 1)

/obj/item/gun/ballistic/shotgun/shiptest_pump/gaboon
	var/factory_stock_extended = FALSE

/obj/item/gun/ballistic/shotgun/shiptest_pump/gaboon/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	add_item_action(/datum/action/item_action/shiptest_gaboon_stock)

/obj/item/gun/ballistic/shotgun/shiptest_pump/gaboon/update_overlays()
	. = ..()
	var/mutable_appearance/stock = mutable_appearance('modular_rimstation/shiptest_weapons/icons/game_gaboon_stock.dmi', factory_stock_extended ? "gaboon_stock-on-attached" : "gaboon_stock-attached")
	stock.pixel_w = -9
	. += stock

/obj/item/gun/ballistic/shotgun/shiptest_pump/gaboon/proc/toggle_factory_stock(mob/user)
	if(!user.is_holding(src))
		return FALSE
	factory_stock_extended = !factory_stock_extended
	update_weight_class(initial(w_class) + factory_stock_extended)
	shiptest_manual_wielded_spread = max(0, initial(shiptest_manual_wielded_spread) - (factory_stock_extended ? 5 : 0))
	shiptest_manual_wielded_recoil = max(0, initial(shiptest_manual_wielded_recoil) - (factory_stock_extended ? 2 : 0))
	shiptest_manual_wield_delay = max(0, initial(shiptest_manual_wield_delay) - (factory_stock_extended ? 0.4 SECONDS : 0))
	shiptest_manual_grip_slowdown = initial(shiptest_manual_grip_slowdown) + (factory_stock_extended ? 0.1 : 0)
	if(HAS_TRAIT(src, TRAIT_WIELDED))
		var/datum/component/shiptest_manual_grip/grip = GetComponent(/datum/component/shiptest_manual_grip)
		grip.wield(src, user)
	balloon_alert(user, factory_stock_extended ? "stock unfolded" : "stock folded")
	update_appearance()
	return TRUE

/datum/action/item_action/shiptest_gaboon_stock
	button_icon = 'modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi'
	button_icon_state = "stock"
	name = "Toggle Stock"
	desc = "Fold or unfold the Gaboon's stock."

/datum/action/item_action/shiptest_gaboon_stock/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/shotgun/shiptest_pump/gaboon/gun = target
	return gun.toggle_factory_stock(owner)

/obj/item/gun/ballistic/revolver/shiptest_service/detective/setup_reskins()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/shiptest_detective)

/obj/item/gun/ballistic/revolver/shiptest_service/detective/screwdriver_act(mob/living/user, obj/item/tool)
	if(!user.is_holding(src) || magazine.caliber != initial(magazine.caliber))
		return ..()
	if(magazine.ammo_count(FALSE))
		balloon_alert(user, "unload the cylinder first!")
		return ITEM_INTERACT_BLOCKING
	if(!tool.use_tool(src, user, 3 SECONDS))
		return ITEM_INTERACT_BLOCKING
	if(!user.is_holding(src) || magazine.ammo_count(FALSE) || magazine.caliber != initial(magazine.caliber))
		return ITEM_INTERACT_BLOCKING
	var/obj/item/ammo_casing/shiptest/a357/round_type = /obj/item/ammo_casing/shiptest/a357
	magazine.caliber = initial(round_type.caliber)
	magazine.ammo_type = round_type
	balloon_alert(user, "reworked for .357")
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/ballistic/revolver/shiptest_service/detective/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(shiptest_manual_fire_allowed(user) && chambered?.loaded_projectile && magazine.caliber != initial(magazine.caliber) && prob(100 - (magazine.ammo_count(FALSE) * 5)))
		playsound(src, fire_sound, fire_sound_volume, vary_fire_sound)
		balloon_alert(user, "cylinder failure!")
		explosion(src, 0, 0, 1, 1)
		user.dropItemToGround(src)
		return NONE
	return ..()

/datum/atom_skin/shiptest_detective
	abstract_type = /datum/atom_skin/shiptest_detective
	change_base_icon_state = TRUE

/datum/atom_skin/shiptest_detective/default
	preview_name = "Default"
	new_icon_state = "detective"

/datum/atom_skin/shiptest_detective/stainless
	preview_name = "Stainless Steel"
	new_icon_state = "detective_stainless"

/datum/atom_skin/shiptest_detective/gold
	preview_name = "Gold Trim"
	new_icon_state = "detective_gold"

/datum/atom_skin/shiptest_detective/leopard
	preview_name = "Leopard Spots"
	new_icon_state = "detective_leopard"

/datum/atom_skin/shiptest_detective/peacemaker
	preview_name = "The Peacemaker"
	new_icon_state = "detective_peacemaker"

/datum/atom_skin/shiptest_detective/panther
	preview_name = "Black Panther"
	new_icon_state = "detective_panther"

/obj/item/gun/ballistic/shotgun/shiptest_pump/brimstone/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	AddComponent(/datum/component/automatic_fire/shiptest_slamfire, autofire_shot_delay = max(fire_delay, rack_delay))

/datum/component/automatic_fire/shiptest_slamfire/process_shot()
	var/obj/item/gun/ballistic/shotgun/shiptest_pump/shottie = parent
	if(autofire_stat == AUTOFIRE_STAT_FIRING && COOLDOWN_FINISHED(src, next_shot_cd) && (shottie.chambered && !shottie.chambered.loaded_projectile))
		if(!shottie.shiptest_manual_fire_allowed(shooter))
			stop_autofiring()
			return FALSE
		shottie.rack(shooter)
	return ..()

/obj/item/gun/ballistic/rocketlauncher/shiptest_hammer/Initialize(mapload)
	. = ..()
	if(prob(1))
		name = "\improper Mallet"

/obj/item/gun/ballistic/rocketlauncher/shiptest_hammer/give_gun_safeties()
	return

/obj/item/gun/ballistic/rocketlauncher/shiptest_hammer/load_gun(obj/item/ammo, mob/living/user)
	balloon_alert(user, "sealed launch tube!")
	return FALSE

/obj/item/gun/ballistic/rocketlauncher/shiptest_hammer/unload_ammo(mob/living/user, forced = FALSE)
	return

/obj/item/gun/ballistic/rocketlauncher/shiptest_hammer/update_icon_state()
	. = ..()
	if(!chambered)
		var/spent_state = "[base_icon_state]_empty"
		if(icon_exists(icon, spent_state))
			icon_state = spent_state

/obj/item/gun/ballistic/rocketlauncher/shiptest_hammer/examine(mob/user)
	. = ..()
	if(!chambered)
		. += span_warning("The sealed launch tube is spent.")

#undef SWISS_SEMI
#undef SWISS_BURST
#undef SWISS_AUTO
#undef SWISS_HYBRID
