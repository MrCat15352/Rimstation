/obj/item/gun/energy/shiptest/support/alien
	shiptest_controls = TRUE
	name = "alien pistol"
	desc = "A complicated gun that fires bursts of high-intensity radiation."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "alienpistol"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "alienpistol"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/alien
	pin = /obj/item/firing_pin
	ammo_x_offset = 2
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/particle_rifle
	name = "particle acceleration rifle"
	desc = "An energy-based anti material marksman rifle that uses highly charged particle beams moving at extreme velocities to decimate whatever is unfortunate enough to be targeted by one. <span class='boldnotice'>Hold down left click while scoped to aim, when weapon is fully aimed (Tracer goes from red to green as it charges), release to fire. Moving while aiming or changing where you're pointing at while aiming will delay the aiming process depending on how much you changed.</span>"
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "esniper"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "esniper"
	worn_icon_state = "esniper"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/beam_rifle/hitscan)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/large
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/large, /obj/item/stock_parts/power_store/cell/shiptest/large/empty)
	ammo_x_offset = 3
	ammo_y_offset = 3
	modifystate = FALSE
	charge_sections = 1
	weapon_weight = WEAPON_MEDIUM
	shiptest_wield_required = TRUE
	shiptest_wielded_recoil = 4
	shiptest_aim_delay = 2.5 SECONDS
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	force = 15
	throwforce = 5

/obj/item/gun/energy/shiptest/support/decloner
	name = "biological demolecularisor"
	desc = "A gun that discharges high amounts of controlled radiation to slowly break a target into component elements."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "decloner"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "spur"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/declone)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 1
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/dueling
	shiptest_controls = TRUE
	name = "dueling pistol"
	desc = "High-tech dueling pistol. Launches chaff and projectile according to preset settings."
	icon = 'icons/obj/weapons/guns/energy.dmi'
	icon_state = "dueling_pistol"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32_weapons.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32_weapons.dmi'
	inhand_icon_state = "gun"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/dueling
	ammo_x_offset = 2
	modifystate = FALSE
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/dragnet
	shiptest_controls = TRUE
	name = "\improper DRAGnet"
	desc = "The \"Dynamic Rapid-Apprehension of the Guilty\" net is a revolution in law enforcement technology."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "dragnet"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "dragnet"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/e_gun/dragnet
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/final/dragnet, /obj/item/ammo_casing/energy/shiptest/trap)
	ammo_x_offset = 1
	modifystate = TRUE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	shot_type_fluff_overlay = FALSE

/obj/item/gun/energy/shiptest/support/snare_launcher
	name = "Energy Snare Launcher"
	desc = "Fires an energy snare that slows the target down."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "dragnet"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "dragnet"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/trap)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 1
	modifystate = TRUE
	shiptest_grip_slowdown = 0.35
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/floral
	shiptest_controls = TRUE
	name = "floral somatoray"
	desc = "A tool that discharges controlled radiation which induces mutation in plant cells."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "flora"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32_weapons.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32_weapons.dmi'
	inhand_icon_state = "gun"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/floragun
	ammo_x_offset = 1
	modifystate = TRUE
	shaded_charge = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	automatic_charge_overlays = FALSE
	charge_sections = 6

// The Shiptest sprites encode both the mode and the six charge levels.
/obj/item/gun/energy/shiptest/support/floral/update_overlays()
	. = ..()
	if(!cell)
		return
	var/obj/item/ammo_casing/energy/shot = ammo_type[select]
	var/ratio = get_charge_ratio()
	. += "flora_[shot.select_name]"
	. += ratio ? "flora_charge[ratio]_[shot.select_name]" : "flora_empty"

/obj/item/gun/energy/shiptest/support/gravity
	shiptest_controls = TRUE
	name = "one-point gravitational manipulator"
	desc = "An experimental, multi-mode device that fires bolts of Zero-Point Energy, causing local distortions in gravity. Requires an anomaly core to function."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "gravity_gun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "gravity_gun"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/gravity_gun
	ammo_x_offset = 2
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/mini_crossbow
	shiptest_controls = TRUE
	name = "mini energy crossbow"
	desc = "A weapon favored by syndicate stealth specialists."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "crossbow"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "crossbow"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/recharge/ebow
	modifystate = FALSE
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/crossbow
	shiptest_controls = TRUE
	name = "energy crossbow"
	desc = "A reverse engineered weapon using syndicate technology."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "crossbowlarge"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "crossbow"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/recharge/ebow/large
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/kinetic
	shiptest_controls = TRUE
	name = "kinetic accelerator"
	desc = "A self recharging, ranged self-defense and rock pulverizing tool that does increased damage in low pressure. EXOCOM does not condone use of this weapon against other sentient life."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "kineticgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "kineticgun"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/recharge/kinetic_accelerator
	modifystate = FALSE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/proto_kinetic
	shiptest_controls = TRUE
	recharge_time = 1 SECONDS
	name = "proto-kinetic accelerator"
	desc = "A self-recharging concussive blast mining tool, heavily used by N+S Logistics's Mining Corps both for extracting minerals and dealing with unruly locals. Makosso Technologies's prototype line was produced with top-of-the-line cooling mechanisms. "
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "kineticgunold"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "kineticgunold"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/recharge/kinetic_accelerator
	modifystate = FALSE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/laser_gatling
	shiptest_controls = TRUE
	name = "laser gatling gun"
	desc = "An advanced laser cannon with an incredible rate of fire. Requires a bulky backpack power source to use."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "minigun_spin"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "minigun"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/minigun
	modifystate = FALSE
	w_class = WEIGHT_CLASS_HUGE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/meteor_gun
	name = "meteor gun"
	desc = "For the love of god, make sure you're aiming this the right way!"
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "meteor_gun"
	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'
	inhand_icon_state = "c20r"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/meteor)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/support_potato
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/support_potato)
	ammo_x_offset = 2
	modifystate = FALSE
	selfcharge = TRUE
	self_charge_amount = 1000
	shiptest_fixed_cell = TRUE
	can_charge = FALSE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/meteor_pen
	name = "meteor pen"
	desc = "The pen is mightier than the sword."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "pen"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "pen"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/meteor)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/support_potato
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/support_potato)
	ammo_x_offset = 2
	modifystate = FALSE
	selfcharge = TRUE
	self_charge_amount = 1000
	shiptest_fixed_cell = TRUE
	can_charge = FALSE
	w_class = WEIGHT_CLASS_TINY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/mind_flayer
	name = "\improper Mind Flayer"
	desc = "A prototype weapon recovered from the ruins of Research-Station Epsilon."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "xray"
	shiptest_dynamic_hand = TRUE
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "xray0"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/mindflayer)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 2
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/plasma_cutter
	shiptest_controls = TRUE
	name = "plasma cutter"
	desc = "An engineering tool capable of expelling concentrated plasma bursts. You could use it to cut limbs off xenos! Or, you know, cut through walls."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "plasmacutter"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "plasmacutter"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/plasmacutter
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 12
	throwforce = 5

/obj/item/gun/energy/shiptest/support/plasma_cutter_advanced
	shiptest_controls = TRUE
	name = "advanced plasma cutter"
	desc = "An engineering tool capable of expelling concentrated plasma bursts. You could use it to cut limbs off xenos! Or, you know, cut through walls."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "adv_plasmacutter"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "adv_plasmacutter"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/plasmacutter/adv
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 15
	throwforce = 5

/obj/item/gun/energy/shiptest/support/slowpoke
	name = "Slowpoke"
	desc = "The work of a truly genius gunsmith, altered and \"improved\" by a truly deranged Nanotrasen scientist, using components from a kinetic accelerator and beam rifle. Draw, partner!"
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "spur"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "spur"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/spur)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	shiptest_fixed_cell = TRUE
	ammo_x_offset = 2
	modifystate = FALSE
	selfcharge = TRUE
	self_charge_amount = 1000
	charge_delay = 1
	shiptest_wielded_recoil = 1
	shiptest_charge_display = TRUE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/temperature
	shiptest_controls = TRUE
	name = "temperature gun"
	desc = "A gun that changes temperatures."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "freezegun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "spur"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/temperature
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/temperature_security
	shiptest_controls = TRUE
	name = "security temperature gun"
	desc = "A weapon that can only be used to its full potential by the truly robust."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "freezegun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "spur"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/temperature/security
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/tesla_cannon
	shiptest_controls = TRUE
	name = "tesla cannon"
	desc = "A gun that shoots balls of \"tesla\", whatever that is."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "tesla"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "tesla"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/tesla_cannon
	inhand_x_dimension = 32
	modifystate = FALSE
	shaded_charge = TRUE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/wormhole
	shiptest_controls = TRUE
	name = "bluespace wormhole projector"
	desc = "A projector that emits high density quantum-coupled bluespace beams."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "wormhole_projector"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "wormhole_projector1"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/wormhole_projector/core_inserted
	base_icon_state = "wormhole_projector"
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/redtag
	shiptest_controls = TRUE
	name = "laser tag gun"
	desc = "A retro laser gun modified to fire harmless beams red of light. Sound effects included!"
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "redtag"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "laser"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/laser/redtag
	ammo_x_offset = 2
	modifystate = FALSE
	shaded_charge = TRUE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/bluetag
	shiptest_controls = TRUE
	name = "laser tag gun"
	desc = "A retro laser gun modified to fire harmless blue beams of light. Sound effects included!"
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "bluetag"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "laser"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/laser/bluetag
	ammo_x_offset = 2
	modifystate = FALSE
	shaded_charge = TRUE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
