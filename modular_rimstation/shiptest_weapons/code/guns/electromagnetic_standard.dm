/obj/item/gun/energy/shiptest/retro
	name = "SL L-104 Laser Gun"
	desc = "An antiquated model of the L-204, no longer used or sold by Sharplite. Nevertheless, the sheer popularity of this model makes it a somewhat common sight to this day."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "retro"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "laser"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/laser/eoehoma)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 1
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_SOFT_RED
	spread = 10
	shiptest_wielded_spread = 0

/obj/item/gun/energy/shiptest/retro/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/wasp
	name = "Wasp"
	desc = "While the E-40 was the finest laser rifle of it's day, many have failed over the years to time. This is the New Frontiersmen solution to that problem. Removing the ballistic parts while keeping the internal electronics. They also take modern Makosso-Warra power cells in exchange for a weaker lens."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "wasp"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "wasp"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "wasp"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/lasergun/eoehoma/wasp)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 1
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_SOFT_RED
	spread = 25
	shiptest_wielded_spread = 12
	shiptest_grip_slowdown = 0.3
	shiptest_select_automatic = FALSE
	shiptest_start_automatic = TRUE

/obj/item/gun/energy/shiptest/wasp/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/x00
	name = "SL X-00 Laser Gun"
	desc = "This is the SL X-00, an antique laser gun, out of production for decades and well beyond anyone's capacity to recreate. All craftsmanship is of the highest quality. It is decorated with ashdrake leather and chrome. The gun menaces with spikes of energy. On the item is an image of a space ship. The ship is exploding."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "caplaser"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "caplaser"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/laser/antique)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	shiptest_fixed_cell = TRUE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 3
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_SOFT_RED
	selfcharge = TRUE
	self_charge_amount = 1000
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | ACID_PROOF
	spread = 5
	shiptest_wielded_spread = 2

/obj/item/gun/energy/shiptest/ecm50
	name = "ECM-50"
	desc = "An extensive modification of the Eoehoma E-50 Emitter by Clover Photonics, customized for CLIP-BARD to fight Xenofauna. Sacrifices some of the E-50's raw power for vastly improved energy efficiency, while preserving its incendiary side-effects."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "cm50"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "cm50"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "cm50"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/laser/eoehoma/e50/clip)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/large
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/large)
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_MEDIUM
	slot_flags = 0
	force = 10
	throwforce = 5
	ammo_x_offset = 4
	modifystate = FALSE
	shaded_charge = TRUE
	charge_sections = 4
	light_color = COLOR_SOFT_RED
	shiptest_wield_required = TRUE
	spread = 20
	shiptest_wielded_spread = 0
	shiptest_grip_slowdown = 0.6
	shiptest_wield_delay = 0.7 SECONDS

/obj/item/gun/energy/shiptest/e10
	name = "E-10 laser pistol"
	desc = "A very old laser weapon. Despite the extreme age of some of these weapons, they are sometimes preferred to newer, mass-produced Makosso-Warra laser weapons."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "e10"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "e_generickill4"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/lasergun/eoehoma, /obj/item/ammo_casing/energy/shiptest/lasergun/eoehoma/heavy)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 1
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_SOFT_RED
	spread = 10
	shiptest_wielded_spread = 6
	shiptest_grip_slowdown = 0.05
	shiptest_wield_delay = 0.2 SECONDS

/obj/item/gun/energy/shiptest/e10/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/e60
	name = "E-60 personal defense disabler"
	desc = "A self-defense weapon that exhausts organic targets, weakening them until they collapse."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "e60"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "e_genericdisable4"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/nanotrasen)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_SOFT_RED
	spread = 4
	shiptest_wielded_spread = 2

/obj/item/gun/energy/shiptest/e60/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/e11
	name = "E-11 hybrid energy rifle"
	desc = "A hybrid energy gun fondly remembered as one of the worst weapons ever made. It hurts, but that's only if it manages to hit its target."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "e11"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "e_generickill4"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler, /obj/item/ammo_casing/energy/shiptest/laser/eoehoma)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 0
	modifystate = TRUE
	shaded_charge = TRUE
	light_color = COLOR_SOFT_RED
	spread = 40
	shiptest_wielded_spread = 30
	shiptest_grip_slowdown = 0.35

/obj/item/gun/energy/shiptest/e11/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/e80
	name = "\improper E-80"
	desc = "A hybrid energy rifle with a removable power cell and selectable disabler and laser modes."
	icon = 'modular_rimstation/shiptest_weapons/icons/e80_world.dmi'
	icon_state = "e80"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/e80_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/e80_right.dmi'
	inhand_icon_state = "e80"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler, /obj/item/ammo_casing/energy/shiptest/laser/eoehoma)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	spread = 4
	shiptest_wielded_spread = 2

/obj/item/gun/energy/shiptest/e80/update_icon_state()
	. = ..()
	// The world sprite already uses the standard cell overlay.
	var/hand_state = cell ? initial(inhand_icon_state) : "e80_no_cell"
	if(inhand_icon_state != hand_state)
		inhand_icon_state = hand_state
		update_slot_icon()
