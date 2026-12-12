/obj/item/gun/ballistic/automatic/shiptest_smg/pounder
	name = "Pounder"
	desc = "An unusual submachine gun of Frontiersman make. A miniscule cartridge lacking both stopping power and armor penetration is compensated for with best-in-class ammunition capacity and cycle rate. Chambered in .22 LR."
	icon = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic.dmi'
	icon_state = "pounder"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic_right.dmi'
	inhand_icon_state = "pounder"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic_worn.dmi'
	worn_icon_state = "pounder"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c22lr/pounder
	weapon_weight = WEAPON_MEDIUM
	bolt_type = BOLT_TYPE_STANDARD
	mag_display = TRUE
	can_suppress = FALSE
	actions_types = list()
	starts_automatic = TRUE
	// SSprojectiles can advance automatic fire once per decisecond.
	fire_delay = 0.1 SECONDS
	spread = 50
	wielded_spread = 25
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/pounder.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/pounder_cocked.ogg'
	rack_sound_vary = FALSE
	load_sound = 'modular_rimstation/shiptest_weapons/sound/pounder_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/pounder_reload.ogg'
	load_sound_vary = FALSE
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/pounder_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/pounder_unload.ogg'
	eject_sound_vary = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/pounder/add_seclight_point()
	AddComponent(/datum/component/seclite_attachable, light_overlay_icon = 'icons/obj/weapons/guns/flashlights.dmi', light_overlay = "flight", overlay_x = 39, overlay_y = 16)

/obj/item/ammo_box/magazine/shiptest_c22lr/pounder/empty
	start_empty = TRUE
