/obj/item/ammo_box/magazine/shiptest_c10mm
	parent_type = /obj/item/ammo_box/magazine/shiptest_counter
	abstract_type = /obj/item/ammo_box/magazine/shiptest_c10mm
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	ammo_type = /obj/item/ammo_casing/shiptest/c10mm
	caliber = "Shiptest 10mm"

/obj/item/ammo_box/magazine/shiptest_c46
	parent_type = /obj/item/ammo_box/magazine/shiptest_counter
	abstract_type = /obj/item/ammo_box/magazine/shiptest_c46
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm
	caliber = "Shiptest 4.6x30mm"

/obj/item/ammo_box/magazine/shiptest_c9mm/zip
	name = "Budget pistol magazine (9mm)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "zip_mag-1"
	base_icon_state = "zip_mag"
	max_ammo = 8
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/surplus

/obj/item/ammo_box/magazine/shiptest_c9mm/glock
	name = "Glock 9x18mm magazine"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "glock-1"
	base_icon_state = "glock"
	max_ammo = 17

/obj/item/ammo_box/magazine/shiptest_c9mm/glock/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c10mm/ringneck
	name = "Ringneck pistol magazine (10mm)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "ringneck_mag-1"
	base_icon_state = "ringneck_mag"
	max_ammo = 8

/obj/item/ammo_box/magazine/shiptest_c10mm/ringneck/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c10mm/cottonmouth
	name = "Cottonmouth magazine (10mm)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "rattlesnake_mag_12"
	base_icon_state = "rattlesnake_mag"
	max_ammo = 14
	counter_step = 3
	counter_separator = "_"

/obj/item/ammo_box/magazine/shiptest_c10mm/cottonmouth/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c10mm/cm23
	name = "CM-23 pistol magazine (10mm)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "cm23_mag-1"
	base_icon_state = "cm23_mag"
	max_ammo = 10

/obj/item/ammo_box/magazine/shiptest_c10mm/cm23/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c10mm/mongrel
	name = "Mongrel magazine (10mm)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "mongrel_mag-24"
	base_icon_state = "mongrel_mag"
	max_ammo = 24
	counter_step = 3

/obj/item/ammo_box/magazine/shiptest_c10mm/mongrel/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c10mm/mongrel/rubber
	name = "Mongrel magazine (10mm RUBBER)"
	ammo_type = /obj/item/ammo_casing/shiptest/c10mm/rubber

/obj/item/ammo_box/magazine/shiptest_c46/podium
	name = "Podium magazine (4.6x30mm)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "podium_mag-12"
	base_icon_state = "podium_mag"
	max_ammo = 12

/obj/item/ammo_box/magazine/shiptest_c46/topload
	name = "Toploaded magazine (4.6x30mm)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "46x30mmt-30"
	base_icon_state = "46x30mmt"
	max_ammo = 30
	counter_step = 6
	counter_nonzero_floor = 0

/obj/item/ammo_box/magazine/shiptest_c46/topload/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c46/topload/ap
	name = "Toploaded magazine (4.6x30mm AP)"
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm/ap
	base_icon_state = "46x30mmtA"
	icon_state = "46x30mmtA-30"

/obj/item/ammo_box/magazine/shiptest_c46/skm
	name = "SKM-24v magazine (4.6x30mm)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "skmcarbine_mag-1"
	base_icon_state = "skmcarbine_mag"
	max_ammo = 30

/obj/item/ammo_box/magazine/shiptest_c46/skm/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c46/skm/recycled
	name = "SKM-24v magazine (4.6x30mm RECYCLED)"
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm/recycled

/obj/item/ammo_box/magazine/shiptest_p16
	name = "CM-82 magazine (5.56x42mm CLIP)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "p16_mag-1"
	base_icon_state = "p16_mag"
	max_ammo = 30
	parent_type = /obj/item/ammo_box/magazine/shiptest_counter
	ammo_type = /obj/item/ammo_casing/shiptest/a556_42
	caliber = "5.56x42mm CLIP"

/obj/item/ammo_box/magazine/shiptest_p16/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_p16/extended
	name = "Extended CM-82 magazine (5.56x42mm CLIP)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "p16_mag_extended-1"
	base_icon_state = "p16_mag_extended"
	max_ammo = 45

/obj/item/ammo_box/magazine/shiptest_p16/extended/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_p16/casket
	name = "Casket CM-82 magazine (5.56x42mm CLIP)"
	icon = 'modular_rimstation/shiptest_weapons/icons/production_magazines.dmi'
	icon_state = "p16_mag_casket-1"
	base_icon_state = "p16_mag_casket"
	max_ammo = 60
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_p16/casket/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c46/podium/update_icon_state()
	. = ..()
	var/rounds = ammo_count()
	var/display_count = 0
	switch(rounds)
		if(12)
			display_count = 12
		if(10 to 11)
			display_count = 10
		if(5 to 9)
			display_count = 5
		if(1 to 4)
			display_count = 1
	icon_state = "[base_icon_state]-[display_count]"

/obj/item/ammo_box/magazine/shiptest_c46/podium/empty
	start_empty = TRUE
