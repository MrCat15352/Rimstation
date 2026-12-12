/obj/item/ammo_box/magazine/shiptest_c22lr
	abstract_type = /obj/item/ammo_box/magazine/shiptest_c22lr
	icon = 'modular_rimstation/shiptest_weapons/icons/22lr_magazines.dmi'
	ammo_type = /obj/item/ammo_casing/shiptest_c22lr
	caliber = "22lr"

/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu
	name = "pistol magazine (.22 LR)"
	desc = "A single-stack handgun magazine designed to chamber .22 LR. It's rather tiny, all things considered."
	icon_state = "himehabu_mag-10"
	base_icon_state = "himehabu_mag"
	max_ammo = 10
	w_class = WEIGHT_CLASS_TINY
	multiple_sprites = AMMO_BOX_PER_BULLET
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/hognose
	name = "Hognose magazine (.22 LR)"
	icon_state = "himehabu_mag-8"
	max_ammo = 8

/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/hognose/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c22lr/sporting
	abstract_type = /obj/item/ammo_box/magazine/shiptest_c22lr/sporting

/obj/item/ammo_box/magazine/shiptest_c22lr/sporting/update_icon_state()
	. = ..()
	icon_state = "[base_icon_state]-[length(stored_ammo) ? 1 : 0]"

/obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m17
	name = "Model 17 magazine (.22lr)"
	desc = "A 10-round magazine for the Model 17 \"Micro Target\". These rounds do okay damage with awful performance against armor."
	icon_state = "m17_mag-1"
	base_icon_state = "m17_mag"
	max_ammo = 10

/obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m17/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m12_sporter
	name = "Model 12 magazine (.22lr)"
	desc = "A 25-round magazine for the Model 12 \"Sporter\". These rounds do okay damage with awful performance against armor."
	icon_state = "m12_mag-1"
	base_icon_state = "m12_mag"
	max_ammo = 25

/obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m12_sporter/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c22lr/pounder
	name = "pan magazine (.22 LR)"
	desc = "A 50-round pan magazine for the Pounder submachine gun."
	icon_state = "firestorm_pan"
	max_ammo = 50
	w_class = WEIGHT_CLASS_NORMAL
