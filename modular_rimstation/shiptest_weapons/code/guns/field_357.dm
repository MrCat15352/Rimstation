/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm357
	name = "\improper CM-357"
	desc = "This powerful semi-automatic handgun was designed after it was realised that space was too dangerous in the form of megafauna, and that standard handguns were ineffective as backup weapons. The weapon's heft and power have made it a status symbol among the few Solarian officers able to requisition one. Chambered in .357."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_weapons_48.dmi'
	icon_state = "cm357"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/field_left_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/field_right_32.dmi'
	inhand_icon_state = "clip_generic"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/cm357
	spread = 7
	wielded_spread = 5
	recoil = 4
	wielded_recoil = 1
	fire_delay = 0.2 SECONDS
	grip_settle_delay = 0.2 SECONDS
	wear_rate = 1
	w_class = WEIGHT_CLASS_NORMAL
	weapon_weight = WEAPON_LIGHT
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/deagle.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/slide_lock.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/slide_drop.ogg'
	suppressed_sound = 'modular_rimstation/shiptest_weapons/sound/shot_suppressed.ogg'
	show_bolt_icon = TRUE
	mag_display = FALSE
	empty_indicator = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm357/no_mag
	spawnwithmagazine = FALSE
