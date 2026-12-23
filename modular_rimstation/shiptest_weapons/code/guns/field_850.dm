/obj/item/gun/ballistic/automatic/shiptest_smg/woodsman
	name = "Model 23 Woodsman"
	desc = "A large semi-automatic hunting rifle manufactured by Serene Outdoors. Its powerful cartridge, excellent ergonomics and ease of use make it highly popular for hunting big game Chambered in 8x50mmR."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_weapons_48.dmi'
	icon_state = "woodsman"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/field_left_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/field_right_32.dmi'
	inhand_icon_state = "woodsman"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/field_worn_32.dmi'
	worn_icon_state = "woodsman"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/m23
	spread = 20
	wielded_spread = 0
	recoil = 6
	wielded_recoil = 1.25
	fire_delay = 0.75 SECONDS
	wield_delay = 1.15 SECONDS
	wear_rate = 1
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_MEDIUM
	aim_zoom_tiles = 6
	shiptest_integrated_scope = TRUE
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	can_suppress = FALSE
	wear_minor_threshold = 300
	wear_major_threshold = 700
	wear_maximum = 900
	grip_slowdown = 0.6
	scope_component_type = /datum/component/scope/shiptest_hydra
	bolt_type = BOLT_TYPE_LOCKING
	manual_bolt_hold_open = FALSE
	starts_automatic = FALSE
	actions_types = list()
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/ssg669c.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	suppressed_sound = 'modular_rimstation/shiptest_weapons/sound/shot_suppressed.ogg'
	show_bolt_icon = FALSE
	mag_display = FALSE
	empty_indicator = FALSE
	field_magazine_overlay = TRUE

/obj/item/gun/ballistic/automatic/shiptest_smg/woodsman/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/woodsman/empty
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/m23/empty

/obj/item/gun/ballistic/automatic/shiptest_smg/dragunov
	name = "\improper SR-33m Dragunov sniper rifle"
	desc = "A semiautomatic sniper rifle, famed for it's marksmanship, and is built from the ground up for it. Fires 8x50mmR rounds."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_weapons_64.dmi'
	icon_state = "svd"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/field_left_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/field_right_32.dmi'
	inhand_icon_state = "svd"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/field_worn_32.dmi'
	worn_icon_state = "svd"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/svd_rounds
	spread = 25
	wielded_spread = 0
	recoil = 4
	wielded_recoil = 0.01
	fire_delay = 0.8 SECONDS
	wield_delay = 1 SECONDS
	wear_rate = 1
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_MEDIUM
	aim_zoom_tiles = 8
	shiptest_integrated_scope = TRUE
	slot_flags = ITEM_SLOT_BACK
	can_suppress = FALSE
	wear_minor_threshold = 300
	wear_major_threshold = 700
	wear_maximum = 900
	grip_slowdown = 0.3
	scope_component_type = /datum/component/scope/shiptest_hydra
	bolt_type = BOLT_TYPE_STANDARD
	manual_bolt_hold_open = FALSE
	starts_automatic = FALSE
	actions_types = list()
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/svd_cocked.ogg'
	suppressed_sound = 'modular_rimstation/shiptest_weapons/sound/shot_suppressed.ogg'
	show_bolt_icon = FALSE
	mag_display = TRUE
	empty_indicator = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/dragunov/no_mag
	spawnwithmagazine = FALSE
