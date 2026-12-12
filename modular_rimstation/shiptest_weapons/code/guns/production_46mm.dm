/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/podium
	name = "VI PH46 Podium"
	desc = "A heavy pistol chambered in the high-velocity 4.6mm cartridge, designed to defeat common body armor. Despite the powerful cartridge, it is known to be surprisingly controllable, though not necessarily lightweight. Chambered in 4.6mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "podium"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "podium"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c46/podium
	show_bolt_icon = TRUE
	mag_display = FALSE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/podium.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/rack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/lock_small.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/drop_small.ogg'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/podium/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/podium/schnauzer
	name = "P46 Schnauzer"
	desc = "A modification of Makosso-Warra's \"Podium\" line of pistols made by the IRMG. Typically issued to second line combatants due to the armor piercing potential of the 4.6mm cartridge. Just be careful around the snout. Chambered in 4.6mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "podium_inteq"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "inteq_generic"
	show_bolt_icon = TRUE
	mag_display = FALSE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/podium.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/rack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/lock_small.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/drop_small.ogg'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/podium/schnauzer/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/resolution
	name = "\improper VI PD46 Resolution"
	desc = "A surprisingly compact 4.6mm personal defense weapon with a very unusual design. Though somewhat awkward to reload, the PD46 has excellent shooting ergonomics and excellent accuracy for its class, combined with its armor-penetrating cartridge and low price of entry."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "resolution"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "resolution"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_worn.dmi'
	worn_icon_state = "resolution"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c46/topload
	show_bolt_icon = FALSE
	mag_display = FALSE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/resolution.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	weapon_weight = WEAPON_MEDIUM
	w_class = WEIGHT_CLASS_NORMAL
	can_suppress = FALSE
	fire_delay = 0.13 SECONDS
	wielded_spread = 8
	stock_art = "resolution_stock"
	stock_x = 0
	stock_y = 18

/obj/item/gun/ballistic/automatic/shiptest_smg/resolution/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/resolution/akita
	name = "\improper BDM-50 Akita"
	desc = "A seized VI PD46, modified to Inteq's requirements and standards. Awkward to reload, though has a powerful cartridge with good ergonomics and accuracy."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "resolution_inteq"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "resolution_inteq"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_worn.dmi'
	worn_icon_state = "resolution_inteq"
	show_bolt_icon = FALSE
	mag_display = FALSE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/resolution.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	stock_art = "resolution_inteq_stock"

/obj/item/gun/ballistic/automatic/shiptest_smg/resolution/akita/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/wt550
	name = "\improper VI WT-550 Automatic Rifle"
	desc = "A classic ballistic PDW developed decades ago and produced by Vigilitas Interstellar to this day. Uses 4.6x30mm rounds."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "wt550"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "wt550"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_worn.dmi'
	worn_icon_state = "wt550"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c46/topload
	show_bolt_icon = FALSE
	mag_display = TRUE
	mag_display_ammo = TRUE
	empty_indicator = TRUE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/smg_heavy.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	can_suppress = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/wt550/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/skm24v
	name = "\improper SKM-24v"
	desc = "The SKM-24v was a carbine modification of the SKM-24 during the Frontiersmen War. This, however, is just a shoddy imitation of that carbine, effectively an SKM-24 with a sawed down barrel and a folding wire stock. Can be fired with the stock folded, though accuracy suffers. Chambered in 4.6x30mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "skm_carbine"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "skm_carbine"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_worn.dmi'
	worn_icon_state = "skm_carbine"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c46/skm
	show_bolt_icon = FALSE
	mag_display = TRUE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/skm_smg.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/skm_cocked.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/skm_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/skm_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/skm_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/skm_unload.ogg'
	weapon_weight = WEAPON_MEDIUM
	w_class = WEIGHT_CLASS_NORMAL
	can_suppress = FALSE
	spread = 14
	wielded_spread = 8
	recoil = 6
	wielded_recoil = 2
	wield_delay = 0.6 SECONDS
	wear_rate = 1.6
	stock_art = "skm-carbine-stock"
	stock_x = -6
	stock_y = 20

/obj/item/gun/ballistic/automatic/shiptest_smg/skm24v/no_mag
	spawnwithmagazine = FALSE
