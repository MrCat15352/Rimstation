/obj/item/ammo_box/magazine/shiptest_field/gauss_gauss
	name = "gauss magazine (ferromagnetic pellets)"
	desc = "A 24-round magazine for the prototype gauss rifle. Ferromagnetic pellets do okay damage with significant armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/pellet
	caliber = "Shiptest gauss pellet"
	max_ammo = 24
	count_icon_states = list("1" = "mediummagmag-1", "0" = "mediummagmag-0")
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_magazines_32_32.dmi'
	icon_state = "mediummagmag-1"
	base_icon_state = "mediummagmag"

/obj/item/ammo_box/magazine/shiptest_field/gauss_gauss/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/gauss_claris
	name = "claris internal magazine"
	desc = "Oh god, this shouldn't be here"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/pellet
	caliber = "Shiptest gauss pellet"
	max_ammo = 22

/obj/item/ammo_box/magazine/internal/shiptest/gauss_claris/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/gauss_gar
	name = "GAR tube magazine (ferromagnetic lances)"
	desc = "A 32-round magazined for the GAR assault rifle. Ferromagnetic lances do good damage with significant armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/lance
	caliber = "Shiptest gauss lance"
	max_ammo = 32
	count_icon_states = list("1" = "gar-mag-1", "0" = "gar-mag-0")
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_magazines_32_32.dmi'
	icon_state = "gar-mag-1"
	base_icon_state = "gar-mag"

/obj/item/ammo_box/magazine/shiptest_field/gauss_gar/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/gauss_modelh
	name = "Model H magazine (ferromagnetic slugs)"
	desc = "A 10-round magazine for the Model H pistol. Ferromagnetic slugs are slow and incredibly powerful bullets, but are easily stopped by even a sliver of armor."
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/slug
	caliber = "Shiptest gauss slug"
	max_ammo = 10
	count_icon_states = list("1" = "smallmagmag-1", "0" = "smallmagmag-0")
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_magazines_32_32.dmi'
	icon_state = "smallmagmag-1"
	base_icon_state = "smallmagmag"

/obj/item/ammo_box/magazine/shiptest_field/gauss_modelh/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/gauss_rail
	name = "rail cannon internal mag"
	desc = "Oh god, this shouldn't be here"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/rod
	caliber = "Shiptest gauss rod"
	max_ammo = 2

/obj/item/ammo_box/magazine/internal/shiptest/gauss_rail/empty
	start_empty = TRUE
