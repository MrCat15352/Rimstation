/obj/item/gun/energy/shiptest/amperage
	name = "\improper SL X46 “Amperage” Variable Energy Blaster"
	desc = "A heavy, bulky weapon designed to fire multiple electroplasma or disabler bolts, not unlike a ballistic shotgun. Electroplasma speed tends to lessen the spread and increase effective range over conventional ballistic shotguns."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "x46"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "x46"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "x46"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/scatter/shotgun/sharplite, /obj/item/ammo_casing/energy/shiptest/laser/shotgun/sharplite)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	shiptest_grip_slowdown = 0.4
	shiptest_wield_delay = 0.8 SECONDS
	shiptest_zoom = 2

/obj/item/gun/energy/shiptest/amperage/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/zeta
	name = "\improper SL X-45"
	desc = "A very old looking X-46, it has no stock or much decoration, and it is from before... Hey! What's this screen next to the mode select button?"
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "x46_zeta"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "x46"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "x46"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/scatter/shotgun/sharplite, /obj/item/ammo_casing/energy/shiptest/laser/shotgun/sharplite)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	shiptest_grip_slowdown = 0.4
	shiptest_wield_delay = 0.8 SECONDS
	shiptest_zoom = 2

/obj/item/gun/energy/shiptest/hades
	name = "SL AL655 “Hades” Assault Plasma Rifle"
	desc = "A powerful electroplasma gun with a rapid repeater assembly and many capacitors. The APR rapidly fires heavy electroplasma bolts."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "al655"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "al655"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "al655"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/laser/assault/sharplite)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_MEDIUM
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	spread = 20
	shiptest_grip_slowdown = 0.45
	shiptest_wield_delay = 0.7 SECONDS
	shiptest_select_automatic = TRUE
	shiptest_start_automatic = FALSE

/obj/item/gun/energy/shiptest/barghest
	name = "PP20 “Barghest” APR"
	desc = "A Sharplite Assault Plasma Rifle refinished in Inteq Risk Management Group colors. A powerful weapon that can deliver rapid-fire, armor-penetrating electroplasma bolts."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "al655_inteq"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "al655_inteq"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "al655_inteq"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/laser/assault/sharplite)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_MEDIUM
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	spread = 20
	shiptest_grip_slowdown = 0.45
	shiptest_wield_delay = 0.7 SECONDS
	shiptest_select_automatic = TRUE
	shiptest_start_automatic = FALSE

/obj/item/gun/energy/shiptest/ohm
	name = "SL X26 “Ohm” Variable Energy Pistol"
	desc = "A compact energy pistol that can fire lethal electroplasma bolts or stamina-draining disabler bolts."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "x26"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "x26"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/sharplite, /obj/item/ammo_casing/energy/shiptest/laser/sharplite/efficent)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite_mini
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite_mini)
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 11
	ammo_x_offset = 2
	modifystate = TRUE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	spread = 8
	shiptest_wielded_spread = 4
	shiptest_grip_slowdown = 0.05
	shiptest_wield_delay = 0.2 SECONDS

/obj/item/gun/energy/shiptest/ohm/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/x11
	name = "X11 Advanced Stopping Pistol"
	desc = "An advanced energy revolver with the capacity to shoot both disabler and lethal lasers, as well as futuristic safari nets."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "x11"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "warra_generic"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/sharplite/hos, /obj/item/ammo_casing/energy/shiptest/laser/sharplite/hos, /obj/item/ammo_casing/energy/shiptest/trap)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite_mini
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite_mini)
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 7
	throwforce = 5
	ammo_x_offset = 1
	modifystate = TRUE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	shiptest_grip_slowdown = 0.35

/obj/item/gun/energy/shiptest/rush
	name = "\improper L305 “Rush” Tactical Plasma Gun"
	desc = "A radical development on the X26 frame, fitted with a rapid-cycle plasma chamber and designed to produce sustained bursts of low-power electroplasma bolts."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "l305"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "l305"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "l305"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/laser/sharplite/smg)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_LIGHT
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	shiptest_grip_slowdown = 0.2
	shiptest_select_automatic = TRUE
	shiptest_start_automatic = FALSE

/obj/item/gun/energy/shiptest/sarissa
	name = "SL AL607 “Sarissa” Plasma Accelerator"
	desc = "A heavy electroplasma rifle with an extensive accelerator assembly, with an overall length almost comparable to the average Kepori height. Produces singular electroplasma bolts of impressive power and velocity that strike with enough force and precision to overwhelm most infantry defenses."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "al607"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "al607"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "al607"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/lasergun/sharplite/sniper)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_MEDIUM
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	spread = 40
	shiptest_wielded_spread = 0
	shiptest_grip_slowdown = 0.9
	shiptest_wield_delay = 1.3 SECONDS
	shiptest_zoom = 10
	shiptest_integrated_scope = TRUE

/obj/item/gun/energy/shiptest/surge
	name = "SL L201 “Surge” Marksman Plasma Rifle"
	desc = "A long rifle-sized electroplasma gun. Specialized for long-range shooting, with an extended focusing assembly that produces much higher projectile velocities and more powerful bolts at the cost of power usage."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "l201"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "l201"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "l201"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/lasergun/sharplite/dmr)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 1
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	spread = 12
	shiptest_wielded_spread = 0
	shiptest_grip_slowdown = 0.6
	shiptest_wield_delay = 1 SECONDS
	shiptest_zoom = 6
	shiptest_integrated_scope = TRUE

/obj/item/gun/energy/shiptest/resistor
	name = "SL L204 “Resistor” Plasma Rifle"
	desc = "A rifle-sized, semi-automatic electroplasma gun. It's high powered capacitor gives the Resistor a significant punch compared to it's peers, but consumes much more power."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "l204"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "l204"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "l204"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/laser/assault/sharplite)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 1
	modifystate = FALSE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	spread = 10
	shiptest_wielded_spread = 2
	shiptest_grip_slowdown = 0.3
	shiptest_wield_delay = 0.4 SECONDS
	shiptest_zoom = 2

/obj/item/gun/energy/shiptest/resistor/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/volt
	name = "SL X12 “Volt” Variable Energy Carbine"
	desc = "A short, somewhat hefty carbine that can fire electroplasma or disabler bolts. Popular with security details with low-threat assignments."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "x12"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "x12"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "x12"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/sharplite, /obj/item/ammo_casing/energy/shiptest/laser/sharplite)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 1
	modifystate = TRUE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	spread = 10
	shiptest_wielded_spread = 2
	shiptest_grip_slowdown = 0.3
	shiptest_wield_delay = 0.4 SECONDS

/obj/item/gun/energy/shiptest/volt/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/cadejo
	name = "PP10 “Cadejo” Energy Carbine"
	desc = "A Sharplite X12 VEC refinished in Inteq Risk Management Group colors. Like the base model, it fires lethal electroplasma or nonlethal disabler bolts. The modifications appear to be largely cosmetic."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "x12_inteq"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "x12_inteq"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_worn_32_32.dmi'
	worn_icon_state = "x12_inteq"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/sharplite, /obj/item/ammo_casing/energy/shiptest/laser/sharplite)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 1
	modifystate = TRUE
	shaded_charge = TRUE
	light_color = COLOR_PALE_BLUE_GRAY
	spread = 10
	shiptest_wielded_spread = 2
	shiptest_grip_slowdown = 0.3
	shiptest_wield_delay = 0.4 SECONDS

/obj/item/gun/energy/shiptest/cadejo/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/yari
	name = "SL X01 “Yari” Heavy Variable Pistol"
	desc = "A bulky pistol that can fire devastating electroplasma bolts and disabler shots. An early Sharplite product notable for unusually strong power output."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_weapons_48_32.dmi'
	icon_state = "x01"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "x26"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/sharplite/hos, /obj/item/ammo_casing/energy/shiptest/laser/sharplite/hos, /obj/item/ammo_casing/energy/shiptest/ion/hos)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite, /obj/item/stock_parts/power_store/cell/shiptest/sharplite_plus)
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	ammo_x_offset = 2
	modifystate = TRUE
	shaded_charge = FALSE
	light_color = COLOR_PALE_BLUE_GRAY
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | ACID_PROOF
	shiptest_grip_slowdown = 0.35

/obj/item/gun/energy/shiptest/yari/empty_cell
	dead_cell = TRUE
