// The host checks its safety before firing. The embedded gun has no usable HUD.
/obj/item/gun/energy/shiptest/support/underbarrel_egun/give_gun_safeties()
	return

/obj/item/gun/energy/shiptest/support/underbarrel_e50/give_gun_safeties()
	return

/obj/item/gun/energy/shiptest/support/underbarrel_egun
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler_underbarrel, /obj/item/ammo_casing/energy/shiptest/laser_underbarrel)
	pinless = TRUE
	abstract_type = /obj/item/gun/energy/shiptest/support/underbarrel_egun
	shiptest_no_cell = TRUE

/obj/item/gun/energy/shiptest/support/underbarrel_e50
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/laser/eoehoma/e50/clip)
	pinless = TRUE
	abstract_type = /obj/item/gun/energy/shiptest/support/underbarrel_e50

/obj/item/gun/ballistic/shotgun/shiptest_underbarrel/grenadelauncher
	name = "underbarrel grenade launcher"
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/grenadelauncher
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/grenadelauncher/shiptest_empty
	bolt_type = BOLT_TYPE_NO_BOLT
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/grenade_launch.ogg'
	abstract_type = /obj/item/gun/ballistic/shotgun/shiptest_underbarrel/grenadelauncher

/obj/item/shiptest_underbarrel/shotgun
	name = "underbarrel shotgun"
	desc = "A two shot pump underbarrel shotgun for warding off anyone who gets too close for comfort."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_attachments_32_32.dmi'
	icon_state = "glauncher"
	module_weapon_type = /obj/item/gun/ballistic/shotgun/shiptest_underbarrel

/obj/item/storage/toolbox/guncase/shiptest_ballistic/module_shotgun
	name = "underbarrel shotgun case"
	weapon_to_spawn = /obj/item/shiptest_underbarrel/shotgun
	shiptest_case_spawn_empty = FALSE

/obj/item/shiptest_underbarrel/launch40
	name = "underbarrel 40mm grenade launcher"
	desc = "A single shot 40mm underbarel grenade launcher. A compact way to deliver a big boom."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_attachments_32_32.dmi'
	icon_state = "glauncher"
	module_weapon_type = /obj/item/gun/ballistic/shotgun/shiptest_underbarrel/grenadelauncher

/obj/item/shiptest_underbarrel/egun
	name = "underbarrel energy gun"
	desc = "A compact underbarrel energy gun. The reduction in size makes it less power effiecent per shot than the standard model."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_attachments_32_32.dmi'
	icon_state = "energy"
	module_weapon_type = /obj/item/gun/energy/shiptest/support/underbarrel_egun

/obj/item/storage/toolbox/guncase/shiptest_ballistic/module_egun
	name = "underbarrel energy gun case"
	weapon_to_spawn = /obj/item/shiptest_underbarrel/egun
	shiptest_case_spawn_empty = FALSE

/obj/item/shiptest_underbarrel/e50
	name = "underbarrel energy cannon"
	desc = "An aftermarket conversion of Eoehoma Firearms' E-50 emitter cannon stripped down in order to fit on the rail mounts on other weapons. This less than orthodox conversion strips out most of the E-50's safety mechanisms to cut down on weight and size, making it dangerously prone to overheating even at its reduced power. Heat insulated gloves are reccomended."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_attachments_32_32.dmi'
	icon_state = "e50"
	module_weapon_type = /obj/item/gun/energy/shiptest/support/underbarrel_e50
	heat_damage = 25

/obj/item/shiptest_underbarrel/riot
	name = "underbarrel riot grenade launcher"
	desc = "A multipurpose underbarrel riot grenade launcher, typically issued to law enforcement. Loads any traditonally handthrown grenade. Has a shorter range compared to full size launchers."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_attachments_32_32.dmi'
	icon_state = "riotlauncher"
	module_weapon_type = /obj/item/gun/grenadelauncher/shiptest/underbarrel

/obj/item/storage/toolbox/guncase/shiptest_ballistic/module_riot
	name = "underbarrel riot grenade launcher case"
	weapon_to_spawn = /obj/item/shiptest_underbarrel/riot
	shiptest_case_spawn_empty = FALSE

/obj/item/shiptest_underbarrel/flare
	name = "underbarrel flaregun"
	desc = "An underbarrel flaregun for lighting the path ahead."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_attachments_32_32.dmi'
	icon_state = "riotlauncher"

/obj/item/storage/toolbox/guncase/shiptest_ballistic/module_flare
	name = "underbarrel flaregun case"
	weapon_to_spawn = /obj/item/shiptest_underbarrel/flare
	shiptest_case_spawn_empty = FALSE

/obj/item/shiptest_underbarrel/flamethrower
	name = "underbarrel flamethrower"
	desc = "A compact underbarrel flamethrower holding up to 20 units of fuel, enough for two sprays."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_attachments_32_32.dmi'
	icon_state = "flamethrower"

/obj/item/storage/toolbox/guncase/shiptest_ballistic/module_flamethrower
	name = "underbarrel flamethrower case"
	weapon_to_spawn = /obj/item/shiptest_underbarrel/flamethrower
	shiptest_case_spawn_empty = FALSE
