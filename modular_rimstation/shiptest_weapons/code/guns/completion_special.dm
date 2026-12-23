/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/shiptest_ctf
	item_flags = DROPDEL
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_p16
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_p16/shiptest_ctf

/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/shiptest_ctf
	item_flags = DROPDEL
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/skm_762_40
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_field/skm_762_40/shiptest_ctf

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/shiptest_ctf
	item_flags = DROPDEL
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c10mm/cm23
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_c10mm/cm23/shiptest_ctf

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/mauler/regular/shiptest_ctf
	item_flags = DROPDEL
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/mauler
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/mauler/shiptest_ctf

/obj/machinery/power/emitter/energycannon/shiptest_ctf
	name = "Energy Cannon"

/obj/item/gun/blastcannon/shiptest_debug
	shiptest_controls = TRUE
	inhand_y_dimension = 64
	debug_power = 80
	bombcheck = FALSE

/obj/item/gun/energy/laser/instakill/shiptest
	shiptest_controls = TRUE
	name = "instakill rifle"
	desc = "A specialized ASMD laser-rifle, capable of flat-out disintegrating most targets in a single hit."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_weapons_32_32.dmi'
	icon_state = "instagib"
	ammo_type = list(/obj/item/ammo_casing/energy/instakill)
	force = 60
	charge_sections = 5
	ammo_x_offset = 2
	shaded_charge = FALSE
	pin = /obj/item/firing_pin

/obj/item/gun/energy/laser/instakill/shiptest/red
	name = "instakill rifle"
	desc = "A specialized ASMD laser-rifle, capable of flat-out disintegrating most targets in a single hit. This one has a red design."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_weapons_32_32.dmi'
	icon_state = "instagibred"
	ammo_type = list(/obj/item/ammo_casing/energy/instakill/red)
	force = 60
	charge_sections = 5
	ammo_x_offset = 2
	shaded_charge = FALSE
	pin = /obj/item/firing_pin

/obj/item/gun/energy/laser/instakill/shiptest/blue
	name = "instakill rifle"
	desc = "A specialized ASMD laser-rifle, capable of flat-out disintegrating most targets in a single hit. This one has a blue design."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_weapons_32_32.dmi'
	icon_state = "instagibblue"
	ammo_type = list(/obj/item/ammo_casing/energy/instakill/blue)
	force = 60
	charge_sections = 5
	ammo_x_offset = 2
	shaded_charge = FALSE
	pin = /obj/item/firing_pin

/obj/item/gun/energy/shiptest/support/pulse/prize
	desc = "A prize-pattern pulse rifle."

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/railgun
	name = "\improper PR-05 Mounted Plasma Railgun"
	desc = "A plasma railgun manufactured by Nanotrasen and taking a different direction from their handheld counterpart. Namely utilizing the plasma Nanotrasen had such large quantities of to help with heating and accelerating the projectile. Shoots super-heated high-density iron-tungsten rods at ludicrous speeds."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/carbine
	projectile = /obj/projectile/bullet/shiptest/game/p50/penetrator/railgun
	projectiles = 15
	projectiles_cache = 60
	projectiles_cache_max = 60
	ammo_type = "shiptest railgun rods"
	equip_cooldown = 34
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/blastcannon.ogg'
	icon_state = "mecha_railgun"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_railgun_32_32.dmi'

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer
	shiptest_controls = TRUE
	inhand_x_dimension = 32
	inhand_y_dimension = 32
	name = "blasting hammer"
	desc = "A heavily modified breaching hammer with what appears to be some kind of makeshift loading mechanism bolted on. A brutishly powerful tool for breaking both hull and heads. Loads 12g blanks as propellent to increase it's already impressive destructive power."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_weapons_32_32.dmi'
	icon_state = "blasting-0"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "blasting"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/completion_worn_32_32.dmi'
	worn_icon_state = "blasting"
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_blasting_hammer
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_blasting_hammer
	force = 5
	throwforce = 15
	armour_penetration = 40
	demolition_mod = 2
	weapon_weight = WEAPON_LIGHT
	actions_types = list(/datum/action/item_action/shiptest_hammer_charge)
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/brimstone.ogg'

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/ramzislayer
	name = "ramzislayers hammer"
	desc = "Despite what the name may imply, not this is not a hammer for killing Ramzi. It's a hammer for Ramzi to kill you with."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_weapons_32_32.dmi'
	icon_state = "blasting-0"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "blasting"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/completion_worn_32_32.dmi'
	worn_icon_state = "blasting"
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_blasting_hammer_ramzislayer
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_blasting_hammer_ramzislayer
	force = 5
	throwforce = 15
	armour_penetration = 40
	demolition_mod = 2
	weapon_weight = WEAPON_LIGHT
	actions_types = list(/datum/action/item_action/shiptest_hammer_charge)
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/brimstone.ogg'

/obj/item/gun/energy/shiptest_chrono
	shiptest_controls = TRUE
	name = "T.E.D. Projection Apparatus"
	desc = "It's as if they never existed in the first place."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_weapons_32_32.dmi'
	icon_state = "chronogun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "chronogun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest_chrono)
	pinless = TRUE
	can_charge = FALSE
	item_flags = DROPDEL
	abstract_type = /obj/item/gun/energy/shiptest_chrono

/obj/item/shiptest_ted_pack
	name = "Timestream Eradication Device"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_chrono_pack_32_32.dmi'
	icon_state = "chronobackpack"

/obj/item/gun/energy/shiptest/integrated_lmg
	name = "integrated SAW-80 LMG"
	desc = "A modified Hydra-80 SAW integrated directly into the Assault platform, with a built-in ammo printer pulling directly from the internal cell."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_weapons_48_32.dmi'
	icon_state = "hydra_lmg"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "spur"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/final/integrated_lmg)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/large
	shiptest_fixed_cell = TRUE
	can_charge = FALSE
	use_cyborg_cell = TRUE
	shiptest_start_automatic = TRUE
	shiptest_select_automatic = TRUE

/obj/item/gun/energy/shiptest/integrated_tac
	name = "integrated TAC-rifle"
	desc = "A shoulder-mounted high-caliber ballistic weapon. Capable of supporting prolonged encounters by printing heavy rounds directly off the host cyborg's power supplies."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_weapons_48_32.dmi'
	icon_state = "hydra_lmg"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "spur"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/final/ctac, /obj/item/ammo_casing/energy/shiptest/final/csour, /obj/item/ammo_casing/energy/shiptest/final/csweet)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/large
	shiptest_fixed_cell = TRUE
	can_charge = FALSE
	use_cyborg_cell = TRUE
	shiptest_start_automatic = TRUE
	shiptest_select_automatic = TRUE
