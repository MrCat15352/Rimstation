/obj/projectile/beam/shiptest/disabler/weak/negative_ap/sharplite
	parent_type = /obj/projectile/beam/disabler
	name = "disabler beam"
	damage = 15
	armour_penetration = -30
	range = 9
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/scatter/shotgun/sharplite
	projectile_type = /obj/projectile/beam/shiptest/disabler/weak/negative_ap/sharplite
	e_cost = 1000
	delay = 5
	pellets = 4
	variance = 25
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser.ogg'

/obj/projectile/beam/shiptest/weak/shotgun/sharplite
	name = "laser"
	damage = 20
	armour_penetration = -10
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/shotgun/sharplite
	projectile_type = /obj/projectile/beam/shiptest/weak/shotgun/sharplite
	e_cost = 1000
	delay = 0.4 SECONDS
	pellets = 3
	variance = 25
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/beam/shiptest/laser/assault/sharplite
	name = "laser"
	damage = 25
	armour_penetration = 20
	speed = 1 / 0.3
	wound_bonus = 0
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/assault/sharplite
	projectile_type = /obj/projectile/beam/shiptest/laser/assault/sharplite
	e_cost = 666
	delay = 2
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'

/obj/projectile/beam/shiptest/disabler/sharplite
	parent_type = /obj/projectile/beam/disabler
	name = "disabler beam"
	damage = 30
	armour_penetration = -20
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/sharplite
	projectile_type = /obj/projectile/beam/shiptest/disabler/sharplite
	e_cost = 500
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/projectile/beam/shiptest/laser/sharplite
	name = "laser"
	damage = 25
	armour_penetration = -5
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/sharplite/efficent
	projectile_type = /obj/projectile/beam/shiptest/laser/sharplite
	e_cost = 700
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/sharplite/hos
	projectile_type = /obj/projectile/beam/shiptest/disabler/sharplite
	e_cost = 1000
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/sharplite/hos
	projectile_type = /obj/projectile/beam/shiptest/laser/sharplite
	e_cost = 1000
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/energy/shiptest/trap
	name = "energy snare"
	damage = 0
	range = 4
	damage_type = BURN
	armor_flag = ENERGY
	hitsound = 'modular_rimstation/shiptest_weapons/sound/taserhit.ogg'
	stamina = 0

/obj/item/ammo_casing/energy/shiptest/trap
	projectile_type = /obj/projectile/energy/shiptest/trap
	e_cost = 1000
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "snare"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/beam/shiptest/weak/sharplite
	name = "laser"
	damage = 20
	armour_penetration = -5
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/sharplite/smg
	projectile_type = /obj/projectile/beam/shiptest/weak/sharplite
	e_cost = 396
	delay = 0.13 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire_light.ogg'

/obj/projectile/beam/shiptest/laser/sharplite/sniper
	name = "laser"
	damage = 40
	armour_penetration = 40
	speed = 1 / 0.2
	wound_bonus = 0
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/lasergun/sharplite/sniper
	projectile_type = /obj/projectile/beam/shiptest/laser/sharplite/sniper
	e_cost = 3000
	delay = 1 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'

/obj/projectile/beam/shiptest/laser/sharplite/dmr
	name = "laser"
	damage = 35
	armour_penetration = 30
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/lasergun/sharplite/dmr
	projectile_type = /obj/projectile/beam/shiptest/laser/sharplite/dmr
	e_cost = 1000
	delay = 0.4 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/sharplite
	projectile_type = /obj/projectile/beam/shiptest/laser/sharplite
	e_cost = 555
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/ion/shiptest/weak
	parent_type = /obj/projectile/ion/weak
	name = "ion bolt"
	damage = 10
	damage_type = BURN
	armor_flag = ENERGY

/obj/item/ammo_casing/energy/shiptest/ion/hos
	projectile_type = /obj/projectile/ion/shiptest/weak
	e_cost = 5000
	delay = 10
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "ion"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/ionrifle.ogg'

/obj/effect/projectile/muzzle/shiptest_kalix
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "muzzle_kalix"

/obj/effect/projectile/tracer/shiptest_kalix
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "beam_kalix"

/obj/effect/projectile/impact/shiptest_kalix
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "impact_pgf"

/obj/projectile/beam/shiptest/hitscan/kalix
	name = "concentrated energy beam"
	damage = 25
	armour_penetration = -10
	range = 12
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_kalix
	tracer_type = /obj/effect/projectile/tracer/shiptest_kalix
	impact_type = /obj/effect/projectile/impact/shiptest_kalix
	hitscan_light_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	hitscan_light_range = 0.50
	hitscan_light_intensity = 2
	muzzle_flash_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	impact_light_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	shiptest_beam_decay = 0.8
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/kalix
	projectile_type = /obj/projectile/beam/shiptest/hitscan/kalix
	e_cost = 500
	delay = 1
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "energy"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/kalixsmg.ogg'

/obj/projectile/beam/shiptest/hitscan/disabler
	name = "disabler beam"
	damage = 20
	armour_penetration = -20
	range = 12
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/disabler
	tracer_type = /obj/effect/projectile/tracer/disabler
	impact_type = /obj/effect/projectile/impact/disabler
	hitscan_light_color_override = COLOR_CYAN
	hitscan_light_range = 0.75
	hitscan_light_intensity = 2
	muzzle_flash_color_override = COLOR_CYAN
	impact_light_color_override = COLOR_CYAN
	shiptest_beam_decay = 0.8
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/disabler/hitscan
	projectile_type = /obj/projectile/beam/shiptest/hitscan/disabler
	e_cost = 500
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/projectile/beam/shiptest/hitscan/kalix/hunt
	name = "concentrated energy beam"
	damage = 35
	armour_penetration = 30
	range = 20
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/pulse
	tracer_type = /obj/effect/projectile/tracer/pulse
	impact_type = /obj/effect/projectile/impact/pulse
	hitscan_light_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	hitscan_light_range = 0.50
	hitscan_light_intensity = 2
	muzzle_flash_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	impact_light_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	shiptest_beam_decay = 1
	shiptest_ap_decay = 0.9

/obj/item/ammo_casing/energy/shiptest/kalix/hunt
	projectile_type = /obj/projectile/beam/shiptest/hitscan/kalix/hunt
	e_cost = 2000
	delay = 6
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "energy"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'

/obj/projectile/beam/shiptest/hitscan/kalix/nock
	name = "concentrated energy beam"
	damage = 15
	armour_penetration = -20
	range = 12
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_kalix
	tracer_type = /obj/effect/projectile/tracer/shiptest_kalix
	impact_type = /obj/effect/projectile/impact/shiptest_kalix
	hitscan_light_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	hitscan_light_range = 0.50
	hitscan_light_intensity = 2
	muzzle_flash_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	impact_light_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	shiptest_beam_decay = 0.8
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/kalix/nock
	projectile_type = /obj/projectile/beam/shiptest/hitscan/kalix/nock
	e_cost = 312
	delay = 1
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/kalixsmg.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/hitscan/kalix/nock
	projectile_type = /obj/projectile/beam/shiptest/hitscan/disabler
	e_cost = 312
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/effect/projectile/muzzle/shiptest_pgf
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "muzzle_pgf"

/obj/effect/projectile/tracer/shiptest_pgf
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "beam_pgf"

/obj/effect/projectile/impact/shiptest_pgf
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "impact_pgf"

/obj/projectile/beam/shiptest/hitscan/kalix/pgf
	name = "concentrated energy beam"
	damage = 25
	armour_penetration = -10
	range = 12
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_pgf
	tracer_type = /obj/effect/projectile/tracer/shiptest_pgf
	impact_type = /obj/effect/projectile/impact/shiptest_pgf
	hitscan_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	hitscan_light_range = 0.50
	hitscan_light_intensity = 2
	muzzle_flash_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	impact_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	shiptest_beam_decay = 0.8
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/kalix/pgf
	projectile_type = /obj/projectile/beam/shiptest/hitscan/kalix/pgf
	e_cost = 500
	delay = 1
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "energy"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/kalixsmg.ogg'

/obj/effect/projectile/muzzle/shiptest_pgf_rifle
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "muzzle_pgf_rifle"

/obj/effect/projectile/tracer/shiptest_pgf_rifle
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "beam_pgf_rifle"

/obj/effect/projectile/impact/shiptest_pgf_rifle
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "impact_pgf_rifle"

/obj/projectile/beam/shiptest/hitscan/kalix/pgf/assault
	name = "concentrated energy beam"
	damage = 25
	armour_penetration = 20
	range = 14
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_pgf_rifle
	tracer_type = /obj/effect/projectile/tracer/shiptest_pgf_rifle
	impact_type = /obj/effect/projectile/impact/shiptest_pgf_rifle
	hitscan_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	hitscan_light_range = 0.50
	hitscan_light_intensity = 2
	muzzle_flash_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	impact_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	shiptest_beam_decay = 0.9
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/pgf/assault
	projectile_type = /obj/projectile/beam/shiptest/hitscan/kalix/pgf/assault
	e_cost = 666
	delay = 1
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "AR"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/kalixrifle.ogg'

/obj/projectile/beam/shiptest/hitscan/kalix/pgf/sniper
	name = "concentrated energy beam"
	damage = 35
	armour_penetration = 40
	range = 20
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/laser/emitter
	tracer_type = /obj/effect/projectile/tracer/laser/emitter
	impact_type = /obj/effect/projectile/impact/laser/emitter
	hitscan_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	hitscan_light_range = 0.50
	hitscan_light_intensity = 2
	muzzle_flash_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	impact_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	shiptest_beam_decay = 1
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/pgf/sniper
	projectile_type = /obj/projectile/beam/shiptest/hitscan/kalix/pgf/sniper
	e_cost = 2000
	delay = 6
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "DMR"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'

/obj/projectile/beam/shiptest/hitscan/disabler/heavy
	name = "disabler beam"
	damage = 30
	armour_penetration = -10
	range = 15
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/disabler
	tracer_type = /obj/effect/projectile/tracer/disabler
	impact_type = /obj/effect/projectile/impact/disabler
	hitscan_light_color_override = COLOR_CYAN
	hitscan_light_range = 0.75
	hitscan_light_intensity = 2
	muzzle_flash_color_override = COLOR_CYAN
	impact_light_color_override = COLOR_CYAN
	shiptest_beam_decay = 0.8
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/disabler/hitscan/heavy
	projectile_type = /obj/projectile/beam/shiptest/hitscan/disabler/heavy
	e_cost = 666
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/projectile/beam/shiptest/hitscan/kalix/pgf/nock
	name = "concentrated energy beam"
	damage = 15
	armour_penetration = -20
	range = 12
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_pgf
	tracer_type = /obj/effect/projectile/tracer/shiptest_pgf
	impact_type = /obj/effect/projectile/impact/shiptest_pgf
	hitscan_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	hitscan_light_range = 0.50
	hitscan_light_intensity = 2
	muzzle_flash_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	impact_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	shiptest_beam_decay = 0.8
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/kalix/pgf/nock
	projectile_type = /obj/projectile/beam/shiptest/hitscan/kalix/pgf/nock
	e_cost = 250
	delay = 1
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/kalixrifle.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/hitscan/kalix/pgf/nock
	projectile_type = /obj/projectile/beam/shiptest/hitscan/disabler
	e_cost = 250
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/projectile/beam/shiptest/hitscan/kalix/pgf/pdw
	name = "concentrated energy beam"
	damage = 20
	armour_penetration = 10
	range = 12
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_pgf
	tracer_type = /obj/effect/projectile/tracer/shiptest_pgf
	impact_type = /obj/effect/projectile/impact/shiptest_pgf
	hitscan_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	hitscan_light_range = 0.50
	hitscan_light_intensity = 2
	muzzle_flash_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	impact_light_color_override = LIGHT_COLOR_ELECTRIC_GREEN
	shiptest_beam_decay = 0.9
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/kalix/pgf/pdw
	projectile_type = /obj/projectile/beam/shiptest/hitscan/kalix/pgf/pdw
	e_cost = 765
	delay = 1
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/kalixpistol.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/hitscan/kalix/pgf/pdw
	projectile_type = /obj/projectile/beam/shiptest/hitscan/disabler
	e_cost = 765
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/projectile/beam/shiptest/hitscan/kalix/pistol
	name = "concentrated energy beam"
	damage = 25
	armour_penetration = -10
	range = 12
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_kalix
	tracer_type = /obj/effect/projectile/tracer/shiptest_kalix
	impact_type = /obj/effect/projectile/impact/shiptest_kalix
	hitscan_light_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	hitscan_light_range = 0.50
	hitscan_light_intensity = 2
	muzzle_flash_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	impact_light_color_override = LIGHT_COLOR_ELECTRIC_CYAN
	shiptest_beam_decay = 0.7
	shiptest_ap_decay = 1

/obj/item/ammo_casing/energy/shiptest/kalix/pistol
	projectile_type = /obj/projectile/beam/shiptest/hitscan/kalix/pistol
	e_cost = 1000
	delay = 0
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "energy"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/kalixpistol.ogg'

/obj/projectile/beam/shiptest/laser/nanotrasen/shotgun
	name = "laser"
	damage = 15
	armour_penetration = -10
	range = 15
	speed = 1 / 0.5
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_laser_light"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/shotgun/nanotrasen
	projectile_type = /obj/projectile/beam/shiptest/laser/nanotrasen/shotgun
	e_cost = 1428
	delay = 5
	pellets = 6
	variance = 35
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/laser4.ogg'

/obj/projectile/beam/shiptest/disabler/nanotrasen/shotgun
	parent_type = /obj/projectile/beam/disabler
	name = "disabler beam"
	damage = 15
	armour_penetration = -10
	range = 15
	speed = 1 / 0.5
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_disabler_light"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/scatter/shotgun/nanotrasen
	projectile_type = /obj/projectile/beam/shiptest/disabler/nanotrasen/shotgun
	e_cost = 1428
	delay = 5
	pellets = 6
	variance = 35
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser.ogg'

/obj/projectile/beam/shiptest/laser/nanotrasen/weak
	name = "laser"
	damage = 15
	armour_penetration = -15
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_laser_light"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/smg
	projectile_type = /obj/projectile/beam/shiptest/laser/nanotrasen/weak
	e_cost = 396
	delay = 0.13 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/beam/shiptest/disabler/nanotrasen/weak
	parent_type = /obj/projectile/beam/disabler
	name = "disabler beam"
	damage = 18
	armour_penetration = -10
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_disabler_light"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/smg
	projectile_type = /obj/projectile/beam/shiptest/disabler/nanotrasen/weak
	e_cost = 300
	delay = 0.13 SECONDS
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/projectile/beam/shiptest/laser/nanotrasen/weak/mini
	name = "laser"
	damage = 15
	armour_penetration = 5
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_laser_light"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/nanotrasen/mini
	projectile_type = /obj/projectile/beam/shiptest/laser/nanotrasen/weak/mini
	e_cost = 333
	delay = 0.2 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire_light.ogg'

/obj/projectile/beam/shiptest/disabler/nanotrasen/weak/mini
	parent_type = /obj/projectile/beam/disabler
	name = "disabler beam"
	damage = 18
	armour_penetration = 10
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_disabler_light"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/nanotrasen/mini
	projectile_type = /obj/projectile/beam/shiptest/disabler/nanotrasen/weak/mini
	e_cost = 333
	delay = 0.2 SECONDS
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/projectile/beam/shiptest/laser/nanotrasen
	name = "laser"
	damage = 25
	armour_penetration = -5
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_laser"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/nanotrasen/less
	projectile_type = /obj/projectile/beam/shiptest/laser/nanotrasen
	e_cost = 666
	delay = 0.3 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/beam/shiptest/laser/nanotrasen/assault
	name = "laser"
	damage = 25
	armour_penetration = 20
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_laser_heavy"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/assault/nanotrasen
	projectile_type = /obj/projectile/beam/shiptest/laser/nanotrasen/assault
	e_cost = 500
	delay = 2
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'

/obj/projectile/beam/shiptest/disabler/nanotrasen/assault
	parent_type = /obj/projectile/beam/disabler
	name = "disabler beam"
	damage = 25
	armour_penetration = 20
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_disabler_heavy"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/assault/nanotrasen
	projectile_type = /obj/projectile/beam/shiptest/disabler/nanotrasen/assault
	e_cost = 500
	delay = 2
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/pulse2.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/nanotrasen
	projectile_type = /obj/projectile/beam/shiptest/laser/nanotrasen
	e_cost = 500
	delay = 0.3 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/beam/shiptest/disabler/nanotrasen
	parent_type = /obj/projectile/beam/disabler
	name = "disabler beam"
	damage = 30
	armour_penetration = -20
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_disabler"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler/nanotrasen
	projectile_type = /obj/projectile/beam/shiptest/disabler/nanotrasen
	e_cost = 500
	delay = 0.3 SECONDS
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/projectile/energy/shiptest/electrode/nanotrasen
	parent_type = /obj/projectile/energy/electrode
	name = "electrode"
	damage = 80
	range = 8
	jitter = 20 SECONDS
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	hitsound = 'modular_rimstation/shiptest_weapons/sound/taserhit.ogg'

/obj/item/ammo_casing/energy/shiptest/electrode/nanotrasen
	projectile_type = /obj/projectile/energy/shiptest/electrode/nanotrasen
	e_cost = 5000
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "stun"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser.ogg'

/obj/projectile/beam/shiptest/laser/nanotrasen/dmr
	name = "laser"
	damage = 35
	armour_penetration = 30
	speed = 1 / 0.2
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_laser_hellfire"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/nanotrasen/dmr
	projectile_type = /obj/projectile/beam/shiptest/laser/nanotrasen/dmr
	e_cost = 1000
	delay = 0.7 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/laser4.ogg'

/obj/projectile/energy/shiptest/freeze
	name = "supercooled plasma blast"
	damage = 25
	armour_penetration = -20
	range = 10
	speed = 1 / 0.6
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "plasmaice"

/obj/item/ammo_casing/energy/shiptest/disabler/plasmadisable
	projectile_type = /obj/projectile/energy/shiptest/freeze
	e_cost = 1000
	delay = 8
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "freeze"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'

/obj/projectile/energy/shiptest/frostbite
	name = "chilly plasma blast"
	damage = 20
	armour_penetration = -10
	range = 10
	speed = 1 / 0.5
	eyeblur = 1
	damage_type = BURN
	armor_flag = ENERGY
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "plasmaice"

/obj/item/ammo_casing/energy/shiptest/laser/plasmalaserweak
	projectile_type = /obj/projectile/energy/shiptest/frostbite
	e_cost = 1000
	delay = 7
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "frostbite"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'

/obj/projectile/energy/shiptest/burn
	name = "hot plasma blast"
	damage = 20
	armour_penetration = -5
	range = 10
	speed = 1 / 0.5
	damage_type = BURN
	armor_flag = ENERGY
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "plasmafire"

/obj/item/ammo_casing/energy/shiptest/laser/burn_plasmalaserweak
	projectile_type = /obj/projectile/energy/shiptest/burn
	e_cost = 1000
	delay = 7
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "burn"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'

/obj/projectile/energy/shiptest/immolate
	name = "superheated plasma blast"
	damage = 30
	armour_penetration = 0
	range = 10
	speed = 1 / 0.5
	damage_type = BURN
	armor_flag = ENERGY
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "plasmafire"

/obj/item/ammo_casing/energy/shiptest/laser/burn_plasmalaser
	projectile_type = /obj/projectile/energy/shiptest/immolate
	e_cost = 3333
	delay = 12
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "immolate"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'

/obj/projectile/beam/shiptest/laser/eoehoma
	name = "laser"
	damage = 35
	armour_penetration = 0
	speed = 1 / 0.8
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/eoehoma
	projectile_type = /obj/projectile/beam/shiptest/laser/eoehoma
	e_cost = 1000
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e-fire.ogg'

/obj/projectile/beam/shiptest/laser/eoehoma/wasp
	name = "laser"
	damage = 30
	armour_penetration = 0
	speed = 1 / 0.8
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/lasergun/eoehoma/wasp
	projectile_type = /obj/projectile/beam/shiptest/laser/eoehoma/wasp
	e_cost = 799
	delay = 0.1 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/laser4.ogg'

/obj/projectile/beam/shiptest/laser/nanotrasen/hellfire
	name = "laser"
	damage = 30
	armour_penetration = 25
	speed = 1 / 0.3
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_projectiles_32_32.dmi'
	icon_state = "sl_laser_hellfire"
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/laser/antique
	projectile_type = /obj/projectile/beam/shiptest/laser/nanotrasen/hellfire
	e_cost = 1000
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/laser.ogg'

/obj/projectile/beam/shiptest/emitter/hitscan/clip
	parent_type = /obj/projectile/beam/emitter/hitscan
	name = "emitter beam"
	damage = 35
	armour_penetration = -5
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'
	muzzle_type = /obj/effect/projectile/muzzle/laser/emitter
	tracer_type = /obj/effect/projectile/tracer/laser/emitter
	impact_type = /obj/effect/projectile/impact/laser/emitter

/obj/item/ammo_casing/energy/shiptest/laser/eoehoma/e50/clip
	projectile_type = /obj/projectile/beam/shiptest/emitter/hitscan/clip
	e_cost = 6250
	delay = 0.6 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'

/obj/item/ammo_casing/energy/shiptest/lasergun/eoehoma
	projectile_type = /obj/projectile/beam/shiptest/laser/eoehoma
	e_cost = 1428
	delay = 0.3 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'

/obj/projectile/beam/shiptest/laser/eoehoma/heavy
	name = "laser"
	damage = 40
	armour_penetration = 0
	speed = 1 / 1
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/lasergun/eoehoma/heavy
	projectile_type = /obj/projectile/beam/shiptest/laser/eoehoma/heavy
	e_cost = 10000
	delay = 1 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "overcharge"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'

/obj/projectile/beam/shiptest/disabler
	parent_type = /obj/projectile/beam/disabler
	name = "disabler beam"
	damage = 30
	armour_penetration = -20
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 0
	light_range = 1.5
	light_power = 1
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	hitsound = 'modular_rimstation/shiptest_weapons/sound/tap.ogg'

/obj/item/ammo_casing/energy/shiptest/disabler
	projectile_type = /obj/projectile/beam/shiptest/disabler
	e_cost = 500
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "disable"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'

/obj/projectile/bullet/shiptest/powered/gauss
	name = "ferromagnetic pellet"
	damage = 25
	range = 35
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	light_range = 3
	damage_type = BRUTE
	armor_flag = BULLET
	wound_falloff_tile = 0

/obj/effect/projectile/muzzle/shiptest_gauss
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "muzzle_gauss_rifle"

/obj/effect/projectile/tracer/shiptest_gauss
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32.dmi'
	icon_state = "hc_gauss"

/obj/effect/projectile/impact/shiptest_gauss
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_effects_32_32_obj.dmi'
	icon_state = "hc_gauss"

/obj/projectile/bullet/shiptest/powered/gauss/hc
	name = "ferromagnetic pellet"
	damage = 15
	armour_penetration = 60
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	hitscan = TRUE
	light_range = 0
	damage_type = BRUTE
	armor_flag = BULLET
	wound_falloff_tile = 0
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_gauss
	tracer_type = /obj/effect/projectile/tracer/shiptest_gauss
	impact_type = /obj/effect/projectile/impact/shiptest_gauss

/obj/projectile/bullet/shiptest/powered/gauss/lance
	name = "ferromagnetic lance"
	damage = 30
	armour_penetration = 20
	range = 35
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	light_range = 3
	damage_type = BRUTE
	armor_flag = BULLET
	wound_falloff_tile = 0

/obj/projectile/bullet/shiptest/powered/gauss/lance/hc
	name = "ferromagnetic lance"
	damage = 20
	armour_penetration = 80
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	hitscan = TRUE
	light_range = 0
	damage_type = BRUTE
	armor_flag = BULLET
	wound_falloff_tile = 0
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_gauss
	tracer_type = /obj/effect/projectile/tracer/shiptest_gauss
	impact_type = /obj/effect/projectile/impact/shiptest_gauss

/obj/projectile/bullet/shiptest/powered/gauss/slug
	name = "ferromagnetic slug"
	damage = 50
	armour_penetration = -60
	range = 35
	speed = 1 / 0.8
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	light_range = 3
	damage_type = BRUTE
	armor_flag = BULLET
	wound_falloff_tile = 0

/obj/projectile/bullet/shiptest/powered/gauss/slug/hc
	name = "ferromagnetic lance"
	damage = 25
	armour_penetration = 0
	range = 50
	speed = 1 / 0.8
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	hitscan = TRUE
	light_range = 0
	damage_type = BRUTE
	armor_flag = BULLET
	wound_falloff_tile = 0
	muzzle_type = /obj/effect/projectile/muzzle/shiptest_gauss
	tracer_type = /obj/effect/projectile/tracer/shiptest_gauss
	impact_type = /obj/effect/projectile/impact/shiptest_gauss

/obj/projectile/bullet/shiptest/powered/gauss/rod
	name = "ferrogmagnetic rod"
	damage = 60
	armour_penetration = 50
	range = 35
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	knockdown = 30
	light_range = 3
	damage_type = BRUTE
	armor_flag = BULLET
	wound_falloff_tile = 0
