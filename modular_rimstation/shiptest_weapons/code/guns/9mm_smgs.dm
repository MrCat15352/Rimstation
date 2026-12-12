/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm
	abstract_type = /obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm
	icon = 'modular_rimstation/shiptest_weapons/icons/9mm_weapons.dmi'
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/9mm_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/9mm_right.dmi'
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/9mm_worn.dmi'
	can_suppress = FALSE
	mag_display = TRUE
	load_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/expedition
	name = "\improper VI SGL9 Expedition"
	desc = "A deceptively lightweight submachinegun. Its novel recoil compensation system almost eliminates recoil, and its compact size is well-suited for use aboard ships and stations."
	icon_state = "expedition"
	inhand_icon_state = "expedition"
	worn_icon_state = "expedition"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/expedition
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/vector_fire.ogg'
	wielded_spread = 3

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/expedition/add_seclight_point()
	AddComponent(/datum/component/seclite_attachable, light_overlay_icon = 'icons/obj/weapons/guns/flashlights.dmi', light_overlay = "flight", overlay_x = 33, overlay_y = 16)

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/expedition/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/vector
	name = "\improper Vector carbine"
	desc = "An outdated police carbine based on an old design originating from earth, Solar Federation. Modified by early Nanotrasen and used as an uncommon security SMG. It's also popular among pirates. Chambered in 9x18mm."
	icon_state = "vector"
	inhand_icon_state = "vector"
	worn_icon = null
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/expedition
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/vector_fire.ogg'
	empty_indicator = TRUE

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/vector/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5
	name = "\improper CM-5"
	desc = "SolFed's standard-issue submachine gun. Well-liked for its accuracy, stability, and ease of use compared to other submachineguns. Chambered in 9mm."
	icon_state = "cm5"
	inhand_icon_state = "cm5"
	worn_icon_state = "cm5"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/cm5
	bolt_type = BOLT_TYPE_STANDARD
	manual_bolt_hold_open = TRUE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/cm5.ogg'
	spread = 7
	wielded_spread = 3

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/add_bayonet_point()
	AddComponent(/datum/component/bayonet_attachable, offset_x = 37, offset_y = 19)

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/add_seclight_point()
	AddComponent(/datum/component/seclite_attachable, light_overlay_icon = 'icons/obj/weapons/guns/flashlights.dmi', light_overlay = "flight", overlay_x = 26, overlay_y = 16)

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/rubber
	name = "\improper CM-5 (rubber-loaded)"
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/cm5/rubber

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/spitter
	name = "\improper Spitter"
	desc = "An open-bolt submachine gun favored by the Frontiersmen. This design's origins are unclear, but its simple, robust design has been widely copied throughout the Frontier, and it is stereotypically used by pirates and various criminal groups that value low price and ease of concealment. Chambered in 9mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic.dmi'
	icon_state = "spitter"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic_right.dmi'
	inhand_icon_state = "spitter"
	worn_icon = null
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/spitter
	bolt_type = BOLT_TYPE_OPEN
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT
	actions_types = list(/datum/action/item_action/shiptest_spitter_stock)
	starts_automatic = TRUE
	fire_delay = 0.1 SECONDS
	spread = 35
	wielded_spread = 20
	dual_wield_spread = 35
	wield_delay = 0.2 SECONDS
	recoil = 3
	wear_rate = 0.8
	wear_minor_threshold = 240
	wear_major_threshold = 720
	wear_maximum = 1200
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/spitter.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/spitter_cocked.ogg'
	rack_sound_vary = FALSE
	load_sound = 'modular_rimstation/shiptest_weapons/sound/spitter_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/spitter_reload.ogg'
	load_sound_vary = FALSE
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/spitter_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/spitter_unload.ogg'
	eject_sound_vary = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/spitter/update_overlays()
	. = ..()
	var/mutable_appearance/stock = mutable_appearance(icon, stock_extended ? "spitter_stock-on-attached" : "spitter_stock-attached")
	stock.pixel_w = -22
	stock.pixel_z = 18
	. += stock

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/spitter/proc/toggle_stock(mob/user)
	if(!user.is_holding(src))
		return FALSE
	stock_extended = !stock_extended
	update_weight_class(initial(w_class) + stock_extended)
	wielded_spread = initial(wielded_spread) - (stock_extended ? 5 : 0)
	wielded_recoil = initial(wielded_recoil) - (stock_extended ? 2 : 0)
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

/datum/action/item_action/shiptest_spitter_stock
	name = "Toggle Stock"
	desc = "Fold or unfold the Spitter's stock."

/datum/action/item_action/shiptest_spitter_stock/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/spitter/spitter = target
	return spitter.toggle_stock(owner)
