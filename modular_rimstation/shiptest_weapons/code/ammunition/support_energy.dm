/obj/projectile/beam/pulse/shiptest_support_beam_pulse
	name = "pulse"
	damage = 40
	armour_penetration = -5
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/support/laser/pulse
	projectile_type = /obj/projectile/beam/pulse/shiptest_support_beam_pulse
	parent_type = /obj/item/ammo_casing/energy/laser/pulse
	e_cost = 2000
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "DESTROY"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'

/obj/projectile/beam/laser/shiptest_support_beam_laser
	name = "laser"
	damage = 25
	armour_penetration = -5
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/support/laser
	projectile_type = /obj/projectile/beam/laser/shiptest_support_beam_laser
	parent_type = /obj/item/ammo_casing/energy/laser
	e_cost = 1000
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/ion/shiptest_support_ion
	name = "ion bolt"
	damage = 10
	damage_type = BURN
	armor_flag = ENERGY

/obj/item/ammo_casing/energy/shiptest/support/ion
	projectile_type = /obj/projectile/ion/shiptest_support_ion
	parent_type = /obj/item/ammo_casing/energy/ion
	e_cost = 1000
	delay = 10
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "ion"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/ionrifle.ogg'

/obj/projectile/beam/emitter/hitscan/shiptest_support_beam_emitter_hitscan
	name = "emitter beam"
	damage = 60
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

/obj/item/ammo_casing/energy/shiptest/support/laser/eoehoma/e50
	projectile_type = /obj/projectile/beam/emitter/hitscan/shiptest_support_beam_emitter_hitscan
	e_cost = 12500
	delay = 1 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'

/obj/projectile/beam/shiptest_support_beam_hitscan_laser
	name = "hitscan laser"
	damage = 25
	armour_penetration = -5
	range = 15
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
	muzzle_type = /obj/effect/projectile/muzzle/laser
	tracer_type = /obj/effect/projectile/tracer/laser
	impact_type = /obj/effect/projectile/impact/laser

/obj/item/ammo_casing/energy/shiptest/support/lasergun/hitscan
	projectile_type = /obj/projectile/beam/shiptest_support_beam_hitscan_laser
	e_cost = 830
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/beam/practice/shiptest_support_beam_practice_sharplite
	name = "practice laser"
	damage = 0
	armour_penetration = -5
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.25
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/support/laser/practice/sharplite
	projectile_type = /obj/projectile/beam/practice/shiptest_support_beam_practice_sharplite
	e_cost = 1000
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "practice"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/beam/scatter/shiptest_support_beam_scatter
	name = "laser pellet"
	damage = 5
	armour_penetration = -5
	range = 7
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/support/laser/scatter
	projectile_type = /obj/projectile/beam/scatter/shiptest_support_beam_scatter
	parent_type = /obj/item/ammo_casing/energy/laser/scatter
	e_cost = 1598
	delay = 5
	pellets = 10
	variance = 40
	harmful = TRUE
	select_name = "scatter"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/beam/laser/shiptest_support_beam_laser_slug
	name = "laser slug"
	damage = 20
	armour_penetration = 40
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/support/laser/slug
	projectile_type = /obj/projectile/beam/laser/shiptest_support_beam_laser_slug
	e_cost = 1000
	delay = 0.9 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "slug"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/cs-fire.ogg'

/obj/item/ammo_casing/energy/shiptest/support/disabler/scatter
	projectile_type = /obj/projectile/beam/shiptest/disabler
	parent_type = /obj/item/ammo_casing/energy/scatter
	e_cost = 500
	delay = 5
	pellets = 3
	variance = 15
	harmful = FALSE
	select_name = "scatter"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser.ogg'

/obj/projectile/energy/electrode/shiptest_support_energy_electrode
	name = "electrode"
	damage = 40
	range = 6
	jitter = 20 SECONDS
	damage_type = STAMINA
	stamina = 0
	armor_flag = ENERGY
	hitsound = 'modular_rimstation/shiptest_weapons/sound/taserhit.ogg'

/obj/item/ammo_casing/energy/shiptest/support/electrode
	projectile_type = /obj/projectile/energy/electrode/shiptest_support_energy_electrode
	parent_type = /obj/item/ammo_casing/energy/electrode
	e_cost = 2000
	delay = 5
	pellets = 1
	variance = 0
	harmful = FALSE
	select_name = "stun"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser.ogg'

/obj/projectile/beam/laser/accelerator/shiptest_support_beam_laser_accelerator
	name = "accelerator laser"
	damage = 6
	armour_penetration = -5
	range = 255
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/support/laser/accelerator
	projectile_type = /obj/projectile/beam/laser/accelerator/shiptest_support_beam_laser_accelerator
	parent_type = /obj/item/ammo_casing/energy/laser/accelerator
	e_cost = 5000
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "accelerator"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'

/obj/projectile/beam/xray/shiptest_support_beam_xray
	name = "\improper X-ray beam"
	damage = 15
	armour_penetration = -5
	range = 15
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/support/xray
	projectile_type = /obj/projectile/beam/xray/shiptest_support_beam_xray
	parent_type = /obj/item/ammo_casing/energy/xray
	e_cost = 500
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "energy"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/laser3.ogg'

/obj/item/ammo_casing/energy/shiptest/support/ion/cheap
	projectile_type = /obj/projectile/ion/shiptest_support_ion
	e_cost = 833
	delay = 10
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "ion"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/ionrifle.ogg'

/obj/projectile/beam/shiptest_support_beam_beam_rifle_hitscan
	name = "particle beam"
	damage = 0
	armour_penetration = -5
	range = 150
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	jitter = 10 SECONDS
	hitscan = TRUE
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = ENERGY
	hitsound = 'modular_rimstation/shiptest_weapons/sound/explosion3.ogg'
	tracer_type = /obj/effect/projectile/tracer/tracer/beam_rifle

/obj/item/ammo_casing/energy/shiptest/support/beam_rifle/hitscan
	projectile_type = /obj/projectile/beam/shiptest_support_beam_beam_rifle_hitscan
	e_cost = 10000
	delay = 25
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "beam"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/beam_sniper.ogg'

/obj/projectile/energy/radiation/shiptest_support_energy_declone
	name = "radiation beam"
	damage = 20
	damage_type = TOX
	armor_flag = ENERGY

/obj/item/ammo_casing/energy/shiptest/support/declone
	projectile_type = /obj/projectile/energy/radiation/shiptest_support_energy_declone
	parent_type = /obj/item/ammo_casing/energy/radiation
	e_cost = 1000
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "declone"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/pulse3.ogg'

/obj/projectile/meteor/shiptest_support_meteor
	name = "meteor"
	damage = 0
	damage_type = BRUTE
	armor_flag = BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/support_projectiles_32_32.dmi'
	icon_state = "small1"

/obj/item/ammo_casing/energy/shiptest/support/meteor
	projectile_type = /obj/projectile/meteor/shiptest_support_meteor
	parent_type = /obj/item/ammo_casing/energy/meteor
	e_cost = 100
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "goddamn meteor"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/projectile/beam/mindflayer/shiptest_support_beam_mindflayer
	name = "flayer ray"
	damage = 25
	armour_penetration = -5
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/support/mindflayer
	projectile_type = /obj/projectile/beam/mindflayer/shiptest_support_beam_mindflayer
	parent_type = /obj/item/ammo_casing/energy/mindflayer
	e_cost = 1000
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "MINDFUCK"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/laser.ogg'

/obj/projectile/bullet/shiptest_support_bullet_spur
	name = "sparkling repulsor"
	damage = 30
	range = 20
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	damage_type = BRUTE
	armor_flag = BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/support_projectiles_32_32.dmi'
	icon_state = "spur_high"

/obj/item/ammo_casing/energy/shiptest/support/spur
	projectile_type = /obj/projectile/bullet/shiptest_support_bullet_spur
	e_cost = 1300
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "polar star lens"

/obj/projectile/bullet/shiptest_support_bullet_c299
	name = ".299 Eoehoma caseless bullet"
	damage = 20
	armour_penetration = 10
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/beam/laser/shiptest_support_beam_laser_assault
	name = "laser"
	damage = 25
	armour_penetration = 20
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	eyeblur = 2
	light_range = 1.5
	light_power = 1
	damage_type = BURN
	armor_flag = LASER
	hitsound = 'modular_rimstation/shiptest_weapons/sound/energy_impact1.ogg'

/obj/item/ammo_casing/energy/shiptest/support/laser/assault
	projectile_type = /obj/projectile/beam/laser/shiptest_support_beam_laser_assault
	e_cost = 666
	delay = 2
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'
