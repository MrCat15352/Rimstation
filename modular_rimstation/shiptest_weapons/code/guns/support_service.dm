/obj/item/gun/energy/shiptest/support/e20
	name = "E-20 mining emitter"
	desc = "A basic mining tool that fires concentrated bolts of light, which easily cause flesh, stone, and metal to yield."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "laser"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "laser"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/laser/eoehoma)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 1
	modifystate = FALSE
	shaded_charge = TRUE
	spread = 10
	shiptest_wielded_spread = 0
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/e20/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/support/e50
	name = "E-50 energy emitter"
	desc = "A heavy and extremely powerful laser. Sets targets on fire and kicks ass, but it uses a massive amount of energy per shot and is generally awkward to handle."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "e50"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "e50"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/support_worn_32_32.dmi'
	worn_icon_state = "e50"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/eoehoma/e50)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/large
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/large)
	ammo_x_offset = 4
	modifystate = FALSE
	shaded_charge = FALSE
	charge_sections = 2
	weapon_weight = WEAPON_MEDIUM
	shiptest_wield_required = TRUE
	spread = 20
	shiptest_wielded_spread = 0
	shiptest_grip_slowdown = 0.6
	shiptest_wield_delay = 0.7 SECONDS
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = 0
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/hitscan_pistol
	name = "experimental laser gun"
	desc = "A highly experimental laser gun, with unknown inner workings. It has no markings besides a \"GROUP A\" inscription on the barrel."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "hitscangun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "gun"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/support_worn_32_32.dmi'
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/lasergun/hitscan)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/mini
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/mini)
	ammo_x_offset = 2
	modifystate = FALSE
	shaded_charge = TRUE
	charge_sections = 4
	spread = 10
	shiptest_wielded_spread = 0
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/practice_laser
	name = "practice laser gun"
	desc = "A modified version of the L104 laser gun, this one fires less concentrated energy bolts designed for target practice."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "laser"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "laser"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/practice/sharplite)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 1
	modifystate = FALSE
	shaded_charge = TRUE
	spread = 10
	shiptest_wielded_spread = 0
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/scatter_laser
	name = "scatter laser gun"
	desc = "A laser gun mimicking the function of a shotgun, manufactured with an adjustable lens capable of projecting scattershot or slugs."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "laser"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "laser"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/scatter, /obj/item/ammo_casing/energy/shiptest/support/laser/slug)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 1
	modifystate = FALSE
	shaded_charge = TRUE
	spread = 10
	shiptest_wielded_spread = 0
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/energy_shotgun
	name = "energy shotgun"
	desc = "A combat shotgun gutted and refitted with an internal laser system. Can switch between taser and scattered disabler shots."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "cshotgun"
	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'
	inhand_icon_state = "gun"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/disabler/scatter, /obj/item/ammo_casing/energy/shiptest/support/electrode)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 1
	modifystate = FALSE
	shaded_charge = FALSE
	spread = 10
	shiptest_wielded_spread = 0
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/laser_cannon
	name = "accelerator laser cannon"
	desc = "An advanced laser cannon that does more damage the farther away the target is."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "lasercannon"
	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'
	inhand_icon_state = "gun"
	worn_icon_state = "lasercannon"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/accelerator)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/large
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/large)
	ammo_x_offset = 3
	modifystate = FALSE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/laser_cannon/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/support/xray
	name = "\improper X-ray laser gun"
	desc = "A high-power laser gun capable of expelling concentrated X-ray blasts that pass through multiple soft targets and heavier materials."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "xray"
	shiptest_dynamic_hand = TRUE
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "xray0"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/xray)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 3
	modifystate = FALSE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/service_disabler
	name = "disabler"
	desc = "A self-defense weapon that exhausts organic targets, weakening them until they collapse."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "disabler"
	shiptest_dynamic_hand = TRUE
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "disabler0"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/nanotrasen)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 2
	modifystate = FALSE
	spread = 4
	shiptest_wielded_spread = 2
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/service_disabler/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/support/service_egun
	name = "energy rifle"
	desc = "A basic hybrid energy gun with two settings: disable and kill."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "x12"
	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'
	inhand_icon_state = "gun"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/sharplite, /obj/item/ammo_casing/energy/shiptest/laser/sharplite)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 2
	modifystate = TRUE
	shiptest_grip_slowdown = 0.35
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/service_egun/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/support/hybrid_taser
	name = "hybrid taser"
	desc = "A dual-mode taser designed to fire both short-range high-power electrodes and long-range disabler beams."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "advtaser"
	shiptest_dynamic_hand = TRUE
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "advtaserdisable0"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/electrode, /obj/item/ammo_casing/energy/shiptest/disabler)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 2
	modifystate = TRUE
	spread = 4
	shiptest_wielded_spread = 2
	shiptest_grip_slowdown = 0.35
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/hybrid_taser/empty_cell
	dead_cell = TRUE

/obj/item/gun/energy/shiptest/support/nuclear
	shiptest_controls = TRUE
	name = "advanced energy gun"
	desc = "An energy gun with an experimental miniaturized nuclear reactor that automatically charges the internal power cell."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "nucgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "nucgun"
	worn_icon_state = "gun"
	parent_type = /obj/item/gun/energy/e_gun/nuclear
	ammo_x_offset = 2
	modifystate = TRUE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/rd_pdw
	name = "research director's PDW"
	desc = "A custom energy revolver made with scientific intent, but more importantly booze.  That was long ago. It's just a curiosity now."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "rdpdw"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "gun"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/support_worn_32_32.dmi'
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler/hitscan, /obj/item/ammo_casing/energy/shiptest/support/ion/cheap)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/mini
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/mini)
	ammo_x_offset = 2
	modifystate = TRUE
	charge_sections = 6
	spread = 5
	shiptest_wielded_spread = 2
	shiptest_grip_slowdown = 0.05
	shiptest_wield_delay = 0.2 SECONDS
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/service_taser
	name = "taser gun"
	desc = "A low-capacity, energy-based stun gun used by security teams to subdue targets at range."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "advtaser"
	lefthand_file = 'icons/mob/inhands/weapons/guns_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/guns_righthand.dmi'
	inhand_icon_state = "gun"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/electrode)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	ammo_x_offset = 3
	modifystate = FALSE
	spread = 4
	shiptest_wielded_spread = 2
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5

/obj/item/gun/energy/shiptest/support/captain_scatter
	name = "scatter shot laser rifle"
	desc = "An industrial-grade heavy-duty laser rifle with a modified laser lens to scatter its shot into multiple smaller lasers. The inner-core can self-charge for theoretically infinite use."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "caplaser"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "caplaser"
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/scatter, /obj/item/ammo_casing/energy/shiptest/support/laser/slug)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded, /obj/item/stock_parts/power_store/cell/shiptest/standard/empty, /obj/item/stock_parts/power_store/cell/shiptest/upgraded/empty)
	shiptest_fixed_cell = TRUE
	ammo_x_offset = 3
	modifystate = FALSE
	shaded_charge = FALSE
	selfcharge = TRUE
	self_charge_amount = 1000
	spread = 5
	shiptest_wielded_spread = 2
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
