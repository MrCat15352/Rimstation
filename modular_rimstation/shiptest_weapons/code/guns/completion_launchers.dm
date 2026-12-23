/obj/item/gun/ballistic/rocketlauncher/shiptest_pm9
	shiptest_controls = TRUE
	name = "\improper PML-9"
	desc = "A reusable rocket-propelled grenade launcher."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_launchers_32_32.dmi'
	icon_state = "rocketlauncher"
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shiptest_pm9
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shiptest_pm9
	pin = /obj/item/firing_pin
	fire_delay = 0.4 SECONDS
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'

/obj/item/gun/ballistic/rocketlauncher/shiptest_mako
	shiptest_controls = TRUE
	name = "RR-86 \"Mako\""
	desc = "A large, four-tube rocket launcher, the Mako fires (relatively) small rockets filled with incendiary compound, designed to cause fires and deny enemy movement. Capable of causing significant damage to exosuits on impact, as well."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_launchers_48_32.dmi'
	icon_state = "mako"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "mako"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/completion_worn_32_32.dmi'
	worn_icon_state = "mako"
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shiptest_mako
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shiptest_mako
	pin = /obj/item/firing_pin
	fire_delay = 0.4 SECONDS
	actions_types = list(/datum/action/item_action/shiptest_mako_firemode)
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'

/obj/item/gun/ballistic/rocketlauncher/shiptest_mako/light
	name = "RR-86 \"Mako\""
	desc = "A large, four-tube rocket launcher, the Mako fires (relatively) small rockets filled with incendiary compound, designed to cause fires and deny enemy movement. Capable of causing significant damage to exosuits on impact, as well."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_launchers_48_32.dmi'
	icon_state = "mako"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "mako"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/completion_worn_32_32.dmi'
	worn_icon_state = "mako"
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shiptest_mako/light
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shiptest_mako/light
	pin = /obj/item/firing_pin
	fire_delay = 0.4 SECONDS
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'

/obj/item/gun/grenadelauncher/shiptest
	shiptest_controls = TRUE
	name = "grenade launcher"
	desc = "A terrible, terrible thing. It's really awful!"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_launchers_32_32.dmi'
	icon_state = "riotgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "riotgun"
	grenade_throw_range = 10
	grenade_fuse_time = 4.5 SECONDS
	max_grenades = 3

/obj/item/gun/grenadelauncher/shiptest/underbarrel
	name = "underbarrel riot grenade launcher"
	desc = "An even more terrible thing. Just despicable, really. You shouldn't be seeing this."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_launchers_32_32.dmi'
	icon_state = "riotgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "riotgun"
	grenade_throw_range = 7
	grenade_fuse_time = 4.5 SECONDS
	max_grenades = 1

/obj/item/pneumatic_cannon/speargun
	name = "kinetic speargun"
	desc = "A weapon favored by carp hunters. Fires specialized spears using kinetic energy."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_launchers_32_32.dmi'
	icon_state = "speargun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "speargun"
	w_class = WEIGHT_CLASS_BULKY
	force = 10
	gasPerThrow = 0
	needs_air = FALSE
	range_multiplier = 3
	maxWeightClass = 2
	pressure_setting = 2
	spin_item = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/grenade_launch.ogg'

/obj/item/throwing_star/magspear
	name = "magnetic spear"
	desc = "A reusable spear that fits inside a kinetic speargun."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_spear_32_32.dmi'
	icon_state = "magspear"
	throwforce = 25
	force = 10
	throw_range = 0
	embed_type = /datum/embedding/throwing_star/shiptest_magnetic_spear

/obj/item/gun/energy/shiptest/buster
	name = "replica buster cannon"
	desc = "A replica of T4L1's buster cannon from the popular webseries RILENA. Fires a harmless energy pellet at the target."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_launchers_32_32.dmi'
	icon_state = "buster"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "buster"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/buster)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard)
	gun_flags = NOT_A_REAL_GUN
