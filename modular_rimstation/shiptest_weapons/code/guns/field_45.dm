/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor
	name = "\improper Candor"
	desc = "A classic semi-automatic handgun, widely popular throughout the Frontier. An engraving on the slide marks it as a product of Hunter's Pride. Chambered in .45."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_weapons_48.dmi'
	icon_state = "candor"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/field_left_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/field_right_32.dmi'
	inhand_icon_state = "hp_generic"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/m45
	spread = 7
	wielded_spread = 5
	recoil = 3
	wielded_recoil = 0
	fire_delay = 0.2 SECONDS
	grip_settle_delay = 0.2 SECONDS
	wear_rate = 0.66
	w_class = WEIGHT_CLASS_NORMAL
	weapon_weight = WEAPON_LIGHT
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/candor.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/slide_lock.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	suppressed_sound = 'modular_rimstation/shiptest_weapons/sound/shot_suppressed.ogg'
	show_bolt_icon = TRUE
	mag_display = TRUE
	empty_indicator = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor/factory
	desc = "A classic semi-automatic handgun, widely popular throughout the Frontier. An engraving on the slide marks it as a product of 'Hunter's Pride Arms and Ammunition'. This example has been kept in especially good shape, and may as well be fresh out of the workshop. Chambered in .45."
	wear_rate = 0.6
	name = "Candor (factory)"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/field_left_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/field_right_32.dmi'
	inhand_icon_state = "hp_generic_fresh"

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor/factory/update_overlays()
	. = ..()
	. += "candor_factory"

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor/factory/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor/phenex
	name = "\improper HP Phenex"
	desc = "A uniquely modified version of the Candor, famously created by Hunter's Pride. Named after the daemonic Phoenix of legend that the Ashen Huntsman had once slain, this hell-kissed weapon is more visually intimidating than its original counterpart, but mechanically acts the same. Chambered in .45."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_weapons_48.dmi'
	icon_state = "phenex"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/field_left_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/field_right_32.dmi'
	inhand_icon_state = "hp_phenex"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/m45
	spread = 7
	wielded_spread = 5
	recoil = 3
	wielded_recoil = 0
	fire_delay = 0.2 SECONDS
	grip_settle_delay = 0.2 SECONDS
	wear_rate = 0.66
	w_class = WEIGHT_CLASS_NORMAL
	weapon_weight = WEAPON_LIGHT
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/candor.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/slide_lock.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	suppressed_sound = 'modular_rimstation/shiptest_weapons/sound/shot_suppressed.ogg'
	show_bolt_icon = TRUE
	mag_display = TRUE
	empty_indicator = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra
	name = "C-20r \"Cobra\""
	desc = "A bullpup submachine gun with an integrated suppressor, heavily used by Syndicate strike teams during the ICW. Still sees widespread use by the descendants of the Gorlex Marauders. Chambered in .45."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_weapons_48.dmi'
	icon_state = "cobra"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/field_left_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/field_right_32.dmi'
	inhand_icon_state = "cobra"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/field_worn_32.dmi'
	worn_icon_state = "cobra"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/m45_cobra
	spread = 10
	wielded_spread = 3
	recoil = 4
	wielded_recoil = 0
	fire_delay = 0.1 SECONDS
	wield_delay = 0.5 SECONDS
	wear_rate = 1
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_MEDIUM
	aim_zoom_tiles = 2
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	can_unsuppress = FALSE
	can_suppress = TRUE
	wear_minor_threshold = 300
	wear_major_threshold = 700
	wear_maximum = 900
	grip_slowdown = 0.3
	bolt_type = BOLT_TYPE_STANDARD
	manual_bolt_hold_open = FALSE
	starts_automatic = FALSE
	actions_types = list(/datum/action/item_action/shiptest_toggle_automatic)
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/cm5_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/cm5_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/cm5_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/cm5_unload.ogg'
	suppressed_sound = 'modular_rimstation/shiptest_weapons/sound/shot_suppressed.ogg'
	show_bolt_icon = FALSE
	mag_display = TRUE
	empty_indicator = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/indie
	name = "Cobra-20"
	desc = "An older model of submachine gun manufactured by Scarborough Arms and marketed to mercenaries, law enforcement, and independent militia. Only became popular after the end of the ICW. Chambered in .45."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_weapons_48.dmi'
	icon_state = "cobra20"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/field_left_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/field_right_32.dmi'
	inhand_icon_state = "cobra20"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/field_worn_32.dmi'
	worn_icon_state = "cobra20"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/m45_cobra
	spread = 10
	wielded_spread = 2
	recoil = 4
	wielded_recoil = 0
	fire_delay = (3) + (4 - 1) * (0.8)
	wield_delay = 0.5 SECONDS
	wear_rate = 1
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_MEDIUM
	aim_zoom_tiles = 2
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	can_suppress = TRUE
	wear_minor_threshold = 300
	wear_major_threshold = 700
	wear_maximum = 900
	grip_slowdown = 0.3
	bolt_type = BOLT_TYPE_STANDARD
	manual_bolt_hold_open = FALSE
	starts_automatic = FALSE
	actions_types = list(/datum/action/item_action/toggle_firemode/shiptest)
	burst_size = 4
	burst_delay = 0.8
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/cm5_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/cm5_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/cm5_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/cm5_unload.ogg'
	suppressed_sound = 'modular_rimstation/shiptest_weapons/sound/shot_suppressed.ogg'
	show_bolt_icon = FALSE
	mag_display = TRUE
	empty_indicator = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/indie/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/indie/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	burst_size = 1
	fire_delay = 3

/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/indie/burst_select()
	if(firing_burst)
		return
	. = ..()
	if(!burst_fire_selection)
		fire_delay = 3

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/usp45
	name = "\improper USP .45"
	desc = "USP, a really dark sidearm mostly used by syndicate's special agents. Feel like a secret agent! Chambered in .45."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_weapons_48.dmi'
	icon_state = "usp"
	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'
	inhand_icon_state = "gun"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/usp45_standart
	spread = 7
	wielded_spread = 5
	recoil = 3
	wielded_recoil = -2
	fire_delay = 0.2 SECONDS
	grip_settle_delay = 0.2 SECONDS
	wear_rate = 1
	w_class = WEIGHT_CLASS_NORMAL
	weapon_weight = WEAPON_LIGHT
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/shot_usp45.wav'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/slide_lock.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/slide_drop.ogg'
	suppressed_sound = 'modular_rimstation/shiptest_weapons/sound/shot_suppressed.ogg'
	show_bolt_icon = TRUE
	mag_display = TRUE
	empty_indicator = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/usp45/no_mag
	spawnwithmagazine = FALSE
