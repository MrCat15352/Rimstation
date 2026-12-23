/obj/item/gun/energy/shiptest/bg12
	name = "\improper Etherbor BG-12"
	desc = "The BG-12 is Etherbor Industries's current civilian beam gun model. The BG-12 energy beam gun is practically identical to the military model barring the removal of the full auto mode. Otherwise, it's no different from older beam guns from Kalixcis's history."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "kalixgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "kalixgun"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "kalixgun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/kalix, /obj/item/ammo_casing/energy/shiptest/disabler/hitscan)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/kalix
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	light_color = COLOR_SOFT_RED
	spread = 10
	shiptest_wielded_spread = 3
	shiptest_grip_slowdown = 0.2
	shiptest_wield_delay = 0.7 SECONDS

/obj/item/gun/energy/shiptest/bg12/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/ecm6
	name = "ECM-6"
	desc = "A modernized copy of the ECM-1, CLIP's first service weapon. Features a number of improvements to bring the aging design back into the modern age."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "cm6"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "cm6"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "cm6"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/kalix, /obj/item/ammo_casing/energy/shiptest/disabler/hitscan)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/kalix
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	light_color = COLOR_SOFT_RED
	spread = 10
	shiptest_wielded_spread = 3
	shiptest_grip_slowdown = 0.2
	shiptest_wield_delay = 0.7 SECONDS
	shiptest_select_automatic = TRUE
	shiptest_start_automatic = FALSE

/obj/item/gun/energy/shiptest/ecm1
	name = "ECM-1"
	desc = "This is either a flawless replica, or a genuine example of the colonial-era laser weaponry issued to Free Zohil forces in CLIP's founding years. Over a hundred years old, and especially difficult to source replacement parts for, but still deadly. Kept around for ceremonial use in the CLIP Minutemen, and, rarely, for influential members of all divisions."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "cm1"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "cm1"
	shiptest_dynamic_worn = TRUE
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "cm15"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/kalix)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	light_color = COLOR_SOFT_RED
	spread = 10
	shiptest_wielded_spread = 3
	shiptest_grip_slowdown = 0.2
	shiptest_wield_delay = 0.7 SECONDS
	shiptest_select_automatic = TRUE
	shiptest_start_automatic = FALSE

/obj/item/gun/energy/shiptest/hbs110
	name = "\improper Etherbor HBS-110"
	desc = "Etherbor's most popular hunting beam to date, the HBS-110 boasts pinpoint accuracy at the cost of an objectively unwieldy length. The weapon's non-standard stock design has garnered a cult following for the platform, but has also generated some divisiveness in foreign markets."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "kalixhunt"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "kalixhunt"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "kalixhunt"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/kalix/hunt)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/kalix
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	light_color = COLOR_SOFT_RED
	spread = 40
	shiptest_wielded_spread = 0
	shiptest_grip_slowdown = 0.6
	shiptest_wield_delay = 1.3 SECONDS
	shiptest_zoom = 6
	shiptest_integrated_scope = TRUE

/obj/item/gun/energy/shiptest/hbs110/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/vgf3
	name = "\improper Etherbor VG-F3"
	desc = "The Etherbor Industries VG-F3 is a further refinement of the antiquated beam volleygun concept. The first of its kind to find commercial success in the modern day, the VG-F3 has found a comfortable niche with law enforcement and home defense markets galaxy-wide."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "kalixnock"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "kalixnock"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "kalixnock"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/kalix/nock, /obj/item/ammo_casing/energy/shiptest/disabler/hitscan/kalix/nock)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/kalix
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	light_color = COLOR_SOFT_RED
	spread = 15
	shiptest_wielded_spread = 10
	shiptest_grip_slowdown = 0.2
	shiptest_wield_delay = 0.7 SECONDS
	shiptest_burst_rounds = 4
	burst_delay = 0.1 SECONDS
	shiptest_start_burst = TRUE

/obj/item/gun/energy/shiptest/vgf3/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/bg16
	name = "\improper Etherbor BG-16"
	desc = "Designed as the PGF armed forces primary close-combat weapon, the Etherbor BG-16 trades stability and power at range for an impressive shot capacity."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "pgfgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "pgfgun"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "pgfgun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/kalix/pgf, /obj/item/ammo_casing/energy/shiptest/disabler/hitscan)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/pgf
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	light_color = COLOR_SOFT_RED
	spread = 10
	shiptest_wielded_spread = 3
	shiptest_grip_slowdown = 0.2
	shiptest_wield_delay = 0.7 SECONDS
	shiptest_select_automatic = TRUE
	shiptest_start_automatic = FALSE

/obj/item/gun/energy/shiptest/bg16/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/hbg7
	name = "\improper Etherbor HBG-7"
	desc = "The HBG-7 is the standard-issue rifle weapon of the PGF armed forces. It comes equipped with a special DMR mode that has greater armor piercing for dealing with armored targets."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "pgfheavy"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "pgfheavy"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "pgfheavy"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/pgf/assault, /obj/item/ammo_casing/energy/shiptest/pgf/sniper)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/pgf
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = FALSE
	light_color = COLOR_SOFT_RED
	spread = 20
	shiptest_wielded_spread = 0
	shiptest_grip_slowdown = 0.45
	shiptest_wield_delay = 0.7 SECONDS
	shiptest_select_automatic = TRUE
	shiptest_start_automatic = FALSE

/obj/item/gun/energy/shiptest/hbg7/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/hbg7l
	name = "\improper Etherbor HBG-7L"
	desc = "HBG-7 with a longer barrel and scope. Intended to get the best use out of the DMR mode, it suffers from longer wield times and greater slowdown, but it's longer barrel makes it ideal for precision shooting."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "pgfheavy_sniper"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "pgfheavy_sniper"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "pgfheavy_sniper"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/pgf/assault, /obj/item/ammo_casing/energy/shiptest/pgf/sniper)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/pgf
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = FALSE
	light_color = COLOR_SOFT_RED
	spread = 40
	shiptest_wielded_spread = 0
	shiptest_grip_slowdown = 0.6
	shiptest_wield_delay = 1.3 SECONDS
	shiptest_zoom = 6
	shiptest_integrated_scope = TRUE
	shiptest_select_automatic = TRUE
	shiptest_start_automatic = FALSE

/obj/item/gun/energy/shiptest/hbg7l/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/bgc10
	name = "\improper Etherbor BGC-10"
	desc = "Etherbor's answer to the PGF armed forces' request for a carbine style weapon; the BGC-10 offers greater accuracy and power than the BG-16, while being less cumbersome than the DMR mode equipped HBG series rifles."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "pgfmedium"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "pgfmedium"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "pgfmedium"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/pgf/assault, /obj/item/ammo_casing/energy/shiptest/disabler/hitscan/heavy)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/pgf
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	light_color = COLOR_SOFT_RED
	spread = 15
	shiptest_wielded_spread = 0.5
	shiptest_grip_slowdown = 0.35
	shiptest_wield_delay = 0.7 SECONDS
	shiptest_select_automatic = TRUE
	shiptest_start_automatic = FALSE

/obj/item/gun/energy/shiptest/bgc10/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/vga5
	name = "\improper Etherbor VG-A5"
	desc = "Piggybacking off the success of the VG-F3, the Etherbor Industries VG-A5 Beam Volleygun was designed specifically for contract sale to the PGF armed forces. With the addition of a stronger capacitor and a forward grip, the VG-A5 has found itself popular among marine raiders for its ability to take control of tight spaces."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "pgfnock"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "pgfnock"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "pgfnock"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/kalix/pgf/nock, /obj/item/ammo_casing/energy/shiptest/disabler/hitscan/kalix/pgf/nock)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/pgf
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	light_color = COLOR_SOFT_RED
	spread = 15
	shiptest_wielded_spread = 10
	shiptest_grip_slowdown = 0.2
	shiptest_wield_delay = 0.5 SECONDS
	shiptest_burst_rounds = 5
	burst_delay = 0.1 SECONDS
	shiptest_start_burst = TRUE

/obj/item/gun/energy/shiptest/vga5/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/sgr9
	name = "\improper Etherbor SGR-9"
	desc = "Favored by vehicle crews, artillerymen, logistics personnel and more, the compact frame of the Etherbor SGR-9 is ideal for rear echelon troops who may still expect to see some action."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "pgfpdw"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "pgfpdw"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "pgfpdw"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/kalix/pgf/pdw, /obj/item/ammo_casing/energy/shiptest/disabler/hitscan/kalix/pgf/pdw)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/pgf
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	light_color = COLOR_SOFT_RED
	spread = 10
	shiptest_wielded_spread = 9
	shiptest_grip_slowdown = 0.05
	shiptest_wield_delay = 0.2 SECONDS
	shiptest_burst_rounds = 2
	burst_delay = 0.1 SECONDS
	shiptest_start_burst = TRUE
	shiptest_select_burst = TRUE

/obj/item/gun/energy/shiptest/sgr9/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/sg8
	name = "\improper Etherbor SG-8"
	desc = "Handy and remarkably accurate, the SG-8 is Etherbor's current sidearm offering. While marketed for the military, it's also available for civillians as an upgrade over older and more obsolete beam pistols."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "kalixpistol"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "kalixpistol"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "kalixpistol"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/kalix/pistol)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/kalix
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/kalix, /obj/item/stock_parts/power_store/cell/shiptest/pgf)
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = FALSE
	light_color = COLOR_SOFT_RED
	spread = 5
	shiptest_wielded_spread = 2
	shiptest_grip_slowdown = 0.05
	shiptest_wield_delay = 0.2 SECONDS

/obj/item/gun/energy/shiptest/sg8/empty_cell
	dead_cell = TRUE
