/obj/item/gun/energy/shiptest/support/pulse
	emp_resistance = INFINITY
	name = "pulse rifle"
	desc = "A top-of-the-line, heavy-duty, multifaceted energy rifle with two firing modes. The gold standard for Makosso-Warra's heavier security specialists."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "pulse"
	shiptest_dynamic_hand = TRUE
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "pulseDESTROY0"
	shiptest_dynamic_worn = TRUE
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/support_worn_32_32.dmi'
	worn_icon_state = "pulseDESTROY0"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/pulse, /obj/item/ammo_casing/energy/shiptest/support/laser)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/support_pulse
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/support_pulse)
	shiptest_fixed_cell = TRUE
	ammo_x_offset = 2
	modifystate = TRUE
	charge_sections = 6
	spread = 25
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/pulse_carbine
	emp_resistance = INFINITY
	name = "pulse carbine"
	desc = "A next-generation pulse weapon for Makosso-Warra's security forces. High production costs and logistical issues have limited its deployment to specialist Loss Prevention and Emergency Response units."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "pulse_carbine"
	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'
	inhand_icon_state = "gun"
	shiptest_dynamic_worn = TRUE
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/support_worn_32_32.dmi'
	worn_icon_state = "pulse_carbineDESTROY0"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/pulse, /obj/item/ammo_casing/energy/shiptest/support/laser)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/large
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/large)
	ammo_x_offset = 2
	modifystate = TRUE
	charge_sections = 4
	spread = 25
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/pulse_destroyer
	emp_resistance = INFINITY
	name = "pulse destroyer"
	desc = "A heavy-duty energy rifle built for pure destruction."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "pulse"
	shiptest_dynamic_hand = TRUE
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "pulseDESTROY0"
	shiptest_dynamic_worn = TRUE
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/support_worn_32_32.dmi'
	worn_icon_state = "pulseDESTROY0"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/pulse)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/support_infinite
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/support_infinite)
	shiptest_fixed_cell = TRUE
	ammo_x_offset = 2
	modifystate = TRUE
	charge_sections = 6
	can_charge = FALSE
	spread = 25
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/pulse_pistol
	emp_resistance = INFINITY
	name = "pulse pistol"
	desc = "A pulse rifle in an easily concealed handgun package with low capacity."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "pulse_pistol"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "gun"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/support_worn_32_32.dmi'
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/pulse, /obj/item/ammo_casing/energy/shiptest/support/laser)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/support_pulse_pistol
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/support_pulse_pistol)
	shiptest_fixed_cell = TRUE
	ammo_x_offset = 2
	modifystate = TRUE
	charge_sections = 4
	spread = 25
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_BELT
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/ion_rifle
	name = "ion rifle"
	desc = "A man-portable anti-armor weapon designed to disable mechanical threats at range. The high energy load requires the gun to cooldown between each shot."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "ionrifle"
	shiptest_dynamic_hand = TRUE
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "ionrifle0"
	worn_icon_state = "ionrifle"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/ion)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 2
	ammo_y_offset = 2
	modifystate = FALSE
	shaded_charge = FALSE
	emp_resistance = INFINITY
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/ion_rifle/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/support/ion_carbine
	parent_type = /obj/item/gun/energy/shiptest/support/ion_rifle
	name = "ion carbine"
	desc = "The MK.II Prototype Ion Projector is a lightweight carbine version of the larger ion rifle, built to be ergonomic and efficient."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "ioncarbine"
	shiptest_dynamic_hand = TRUE
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "ioncarbine0"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/ion)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 2
	ammo_y_offset = 0
	modifystate = FALSE
	shaded_charge = FALSE
	emp_resistance = INFINITY
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/ion_carbine/empty_cell
	dead_cell = TRUE
