/obj/item/ammo_box/magazine/shiptest_counter
	abstract_type = /obj/item/ammo_box/magazine/shiptest_counter
	/// Zero uses a binary full or empty image. Positive values are the intervals of the original counter art.
	var/counter_step = 0
	var/counter_separator = "-"
	/// Some counters use their empty image below the first marked interval.
	var/counter_nonzero_floor = 1

/obj/item/ammo_box/magazine/shiptest_counter/update_icon_state()
	. = ..()
	var/rounds = ammo_count()
	var/display_count = !!rounds
	if(counter_step && rounds)
		display_count = rounds >= counter_step ? round(rounds, counter_step) : counter_nonzero_floor
	// A shared atlas may stop at a lower count than this feed's physical capacity.
	var/state = "[base_icon_state][counter_separator][display_count]"
	icon_state = icon_exists(icon, state) ? state : initial(icon_state)

/obj/item/ammo_box/magazine/shiptest_c9mm
	parent_type = /obj/item/ammo_box/magazine/shiptest_counter
	abstract_type = /obj/item/ammo_box/magazine/shiptest_c9mm
	icon = 'modular_rimstation/shiptest_weapons/icons/9mm_magazines.dmi'
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm
	caliber = "shiptest9mm"

/obj/item/ammo_box/magazine/shiptest_c9mm/challenger
	name = "Challenger pistol magazine (9mm)"
	desc = "A 12-round double-stack magazine for the Challenger and Champion pistols."
	icon_state = "commander_mag-12"
	base_icon_state = "commander_mag"
	max_ammo = 12
	counter_step = 2

/obj/item/ammo_box/magazine/shiptest_c9mm/challenger/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c9mm/challenger/ap
	name = "Challenger pistol magazine (9mm AP)"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/ap

/obj/item/ammo_box/magazine/shiptest_c9mm/challenger/hp
	name = "Challenger pistol magazine (9mm HP)"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/hp

/obj/item/ammo_box/magazine/shiptest_c9mm/challenger/rubber
	name = "Challenger pistol magazine (9mm rubber)"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/rubber

/obj/item/ammo_box/magazine/shiptest_c9mm/expedition
	name = "Expedition magazine (9mm)"
	desc = "A 30-round magazine for the Expedition and Vector submachine guns."
	icon_state = "expedition_mag-30"
	base_icon_state = "expedition_mag"
	max_ammo = 30
	counter_step = 6

/obj/item/ammo_box/magazine/shiptest_c9mm/expedition/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c9mm/expedition/ap
	name = "Expedition magazine (9mm AP)"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/ap

/obj/item/ammo_box/magazine/shiptest_c9mm/expedition/rubber
	name = "Expedition magazine (9mm rubber)"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/rubber

/obj/item/ammo_box/magazine/shiptest_c9mm/cm70
	name = "CM-70 machine pistol magazine (9mm)"
	desc = "An 18-round magazine for the CM-70 machine pistol."
	icon_state = "cm70_mag_18"
	base_icon_state = "cm70_mag"
	max_ammo = 18
	counter_step = 3
	counter_separator = "_"

/obj/item/ammo_box/magazine/shiptest_c9mm/cm70/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c9mm/cm5
	name = "CM-5 magazine (9mm)"
	desc = "A 30-round magazine for the CM-5 submachine gun."
	icon_state = "cm5_mag-1"
	base_icon_state = "cm5_mag"
	max_ammo = 30

/obj/item/ammo_box/magazine/shiptest_c9mm/cm5/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c9mm/cm5/rubber
	name = "CM-5 magazine (9mm rubber)"
	desc = "A 30-round magazine for the CM-5 with rubber rounds."
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/rubber

/obj/item/ammo_box/magazine/shiptest_c9mm/cm5/rubber/is_compatible_round(obj/item/ammo_casing/new_round)
	return istype(new_round, /obj/item/ammo_casing/shiptest/c9mm/rubber) && ..()

/obj/item/ammo_box/magazine/shiptest_c9mm/rattlesnake
	name = "Rattlesnake magazine (9mm)"
	desc = "An 18-round double-stack magazine for the Rattlesnake machine pistol."
	icon_state = "rattlesnake_mag_18"
	base_icon_state = "rattlesnake_mag"
	max_ammo = 18
	counter_step = 3
	counter_separator = "_"

/obj/item/ammo_box/magazine/shiptest_c9mm/rattlesnake/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_c9mm/spitter
	name = "Spitter magazine (9mm)"
	desc = "A thin 30-round magazine for the Spitter submachine gun."
	icon_state = "spitter_mag-1"
	base_icon_state = "spitter_mag"
	max_ammo = 30

/obj/item/ammo_box/magazine/shiptest_c9mm/mauler
	name = "Mauler pistol magazine (9mm)"
	desc = "An eight-round magazine for the Mauler pistol."
	icon_state = "mauler_mag-1"
	base_icon_state = "mauler_mag"
	max_ammo = 8

/obj/item/ammo_box/magazine/shiptest_c9mm/mauler/extended
	name = "Mauler machine pistol extended magazine (9mm)"
	desc = "A 12-round magazine for the Mauler machine pistol."
	icon_state = "mauler_extended_mag-1"
	base_icon_state = "mauler_extended_mag"
	max_ammo = 12
