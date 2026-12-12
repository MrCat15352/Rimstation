/obj/item/ammo_box/magazine/shiptest_hydra
	name = "Hydra assault rifle magazine (5.56x42mm CLIP)"
	desc = "A 30-round magazine for the Hydra platform."
	icon = 'modular_rimstation/shiptest_weapons/icons/hydra_magazines.dmi'
	icon_state = "hydra_mag-30"
	base_icon_state = "hydra_mag"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_42
	caliber = "5.56x42mm CLIP"
	max_ammo = 30
	/// How much of the magazine must be full before the rifle's first witness window lights up.
	var/first_witness_window = 20

/obj/item/ammo_box/magazine/shiptest_hydra/update_icon_state()
	. = ..()
	var/rounds = ammo_count()
	var/display_count = first_witness_window && rounds >= 5 ? round(rounds, 5) : !!rounds
	icon_state = "[base_icon_state]-[display_count]"

/obj/item/ammo_box/magazine/shiptest_hydra/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_hydra/small
	name = "Short Hydra assault rifle magazine (5.56x42mm CLIP)"
	desc = "A 20-round magazine for the Hydra platform."
	icon_state = "hydra_small_mag-20"
	base_icon_state = "hydra_small_mag"
	max_ammo = 20
	first_witness_window = 40

/obj/item/ammo_box/magazine/shiptest_hydra/small/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_hydra/extended
	name = "Extended Hydra assault rifle magazine (5.56x42mm CLIP)"
	desc = "A 60-round extended magazine for the Hydra platform."
	icon_state = "hydra_extended_mag-1"
	base_icon_state = "hydra_extended_mag"
	max_ammo = 60
	first_witness_window = 0

/obj/item/ammo_box/magazine/shiptest_hydra/extended/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_hydra/casket
	name = "Casket Hydra assault rifle magazine (5.56x42mm CLIP)"
	desc = "A bulky 100-round magazine for the Hydra platform."
	icon_state = "hydra_casket_mag-1"
	base_icon_state = "hydra_casket_mag"
	max_ammo = 100
	w_class = WEIGHT_CLASS_NORMAL
	first_witness_window = 0
