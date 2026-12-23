/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/mauler/regular
	name = "Mauler pistol"
	desc = "A toned down semi-auto version of the Mauler. Still fast to fire still with better accuracy than it's auto counterpart, but it's still innaccurate compared to most modern pistols. Chambered in 9mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "mauler"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "hp_generic"
	show_bolt_icon = TRUE
	mag_display = FALSE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/mauler.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/slide_lock.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/mauler
	has_automatic_fire = FALSE
	spread = 15
	wielded_spread = 8
	recoil = 4
	wielded_recoil = 0
	fire_delay = 0.12 SECONDS

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact
	name = "\improper CM-5c"
	desc = "A modification of the CM-5 featuring a dramatically shortened barrel and removed stock. Designed for covert operatives to maximize portability without sacrificing firepower, though accuracy at range is abysmal at best. Chambered in 9mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "cm5c"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "cm5c"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_worn.dmi'
	worn_icon_state = "cm5c"
	show_bolt_icon = FALSE
	mag_display = TRUE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/cm5.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	w_class = WEIGHT_CLASS_NORMAL
	spread = 20
	wielded_spread = 10
	recoil = 2
	wielded_recoil = 1
	wield_delay = 0.2 SECONDS
	grip_slowdown = 0.15

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/challenger/commissioner
	name = "PS-03 Commissioner"
	desc = "A modified version of the PS9 Challenger, issued as standard to Inteq Risk Management Group personnel. Features the same excellent handling and high magazine capacity as the original. Chambered in 9mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "commander_inteq"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "inteq_generic"
	show_bolt_icon = TRUE
	mag_display = FALSE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rattlesnake.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/rack_small.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/lock_small.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/drop_small.ogg'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/challenger/commissioner/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake/kingsnake
	name = "MP-84m Kingsnake"
	desc = "A machine pistol obtained from Syndicate stockpiles and lightly modified to Inteq standards. Generally issued only to specialists. Chambered in 9mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "rattlesnake_inteq"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "rattlesnake_inteq"
	show_bolt_icon = TRUE
	mag_display = TRUE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rattlesnake.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/rack_small.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert_alt.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert_alt.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release_alt.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release_alt.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/lock_small.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/drop_small.ogg'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake/kingsnake/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/saber
	name = "\improper Saber SMG"
	desc = "A full-auto 9x18mm submachine gun, designated 'TPG SABR'. Has a threaded barrel for suppressors and a folding stock. This odd gun feels really outdated..."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_small.dmi'
	icon_state = "saber"
	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'
	inhand_icon_state = "gun"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/carried_back.dmi'
	worn_icon_state = "saber"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/expedition
	show_bolt_icon = FALSE
	mag_display = FALSE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/vector_fire.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/skm_cocked.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/smg_unload.ogg'
	weapon_weight = WEAPON_MEDIUM
	w_class = WEIGHT_CLASS_NORMAL
	wield_delay = 0.4 SECONDS
	wielded_spread = 7
	stock_art = "skm-carbine-stock"
	stock_x = -6
	stock_y = 2
	starts_automatic = TRUE

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/saber/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar
	name = "\improper Commissar"
	desc = "A Makosso-Warra-issue handgun, modified with a voice box to further enhance its effectiveness in troop discipline."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "challenger"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "warra_generic"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/challenger
	show_bolt_icon = TRUE
	mag_display = FALSE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/shot.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/rack_small.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/lock_small.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/drop_small.ogg'

/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/zip_pistol
	name = "makeshift pistol"
	desc = "A makeshift open-bolt automatic pistol cobbled together from various scrap bits and stamped steel. the barrel is smoothbore, is lacking a front-sight, and the balancing is uneven."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "brazilpistol"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "brazilpistol"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/carried_back.dmi'
	worn_icon_state = "brazilpistol"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/zip
	show_bolt_icon = FALSE
	mag_display = TRUE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/shot.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	actions_types = list()
	starts_automatic = TRUE
	bolt_type = BOLT_TYPE_OPEN
	fire_delay = 0.15 SECONDS
	spread = 35
	wielded_spread = 15
	recoil = 4
	wielded_recoil = 1.2
	dual_wield_spread = 35
	wear_rate = 3
	wear_minor_threshold = 300
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/glock
	name = "\improper Glock 17"
	desc = "A really old SolFed 9x18mm pistol. Still used by some solarian police forces. It is also popular as a civilian firearm."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "glock"
	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'
	inhand_icon_state = "gun"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/glock
	show_bolt_icon = TRUE
	mag_display = TRUE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/shot_glock.wav'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release.ogg'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/glock/no_mag
	spawnwithmagazine = FALSE
