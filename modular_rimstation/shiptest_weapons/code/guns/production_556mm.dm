/obj/item/gun/ballistic/automatic/shiptest_smg/cm82
	name = "\improper CM-82"
	desc = "Solar Federation's most standard assault rifle, a \"relatively\" new service weapon. Accurate, reliable, and easy to use, the CM-82 replaced the CM-24 as SolFed's assault rifle almost overnight, and has proven immensely popular since. Chambered in 5.56x40mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models.dmi'
	icon_state = "cm82"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_right.dmi'
	inhand_icon_state = "cm82"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/ballistic_models_worn.dmi'
	worn_icon_state = "cm82"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_p16
	show_bolt_icon = FALSE
	mag_display = FALSE
	empty_indicator = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/cm82.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/ar_cock.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/cm82_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/cm82_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/cm82_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/cm82_unload.ogg'
	weapon_weight = WEAPON_MEDIUM
	can_suppress = FALSE
	bolt_type = BOLT_TYPE_STANDARD
	manual_bolt_hold_open = TRUE
	spread = 20
	wielded_spread = 2
	wield_delay = 0.5 SECONDS
	grip_slowdown = 0.5
	fire_delay = 0.18 SECONDS
	light_range = 2
	wear_minor_threshold = 300

/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/no_mag
	spawnwithmagazine = FALSE
