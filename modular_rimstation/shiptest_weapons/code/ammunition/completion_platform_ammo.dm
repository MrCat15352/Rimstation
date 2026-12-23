/obj/projectile/beam/disabler/weak/shiptest_platform_beam_disabler_weak
	name = "disabler beam"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "omnilaser"
	damage = 15
	armour_penetration = -20
	range = 50
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.8
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = STAMINA
	armor_flag = ENERGY

/obj/projectile/beam/laser/shiptest_platform_beam_laser_light
	name = "laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "laser"
	damage = 15
	armour_penetration = -5
	range = 50
	speed = 1 / 0.8
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 2
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = BURN
	armor_flag = LASER

/obj/projectile/beam/laser/shiptest_platform_beam_laser_heavylaser
	name = "heavy laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "heavylaser"
	damage = 40
	armour_penetration = -5
	range = 50
	speed = 1 / 0.8
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 2
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = BURN
	armor_flag = LASER

/obj/projectile/bullet/shiptest/c9mm/rubber/shiptest_platform_bullet_turret_rubber
	name = "rubbershot bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "gauss"
	damage = 5
	armour_penetration = 0
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 30
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/bullet/shiptest_platform_bullet_turret
	name = "bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "gauss"
	damage = 60
	armour_penetration = 0
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/beam/laser/shiptest_platform_beam_weak_penetrator
	name = "laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "laser"
	damage = 15
	armour_penetration = 50
	range = 50
	speed = 1 / 0.8
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 2
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = BURN
	armor_flag = LASER

/obj/projectile/bullet/shiptest_platform_bullet_weakbullet3
	name = "bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "gauss"
	damage = 20
	armour_penetration = 0
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/bullet/shiptest_platform_bullet
	name = "bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "gauss"
	damage = 60
	armour_penetration = 0
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/bullet/shiptest_platform_bullet_midbullet
	name = "bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "gauss"
	damage = 20
	armour_penetration = 0
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 33
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/beam/laser/shiptest_platform_beam_laser_nanotrasen_heavylaser
	name = "laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "sl_laser_heavy"
	damage = 40
	armour_penetration = -5
	range = 50
	speed = 1 / 0.4
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 2
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = BURN
	armor_flag = LASER

/obj/projectile/bullet/shiptest_platform_bullet_a65clip_rubber
	name = "6.5mm CLIP rubber bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "redtrac"
	damage = 10
	armour_penetration = 50
	range = 50
	speed = 1 / 0.2
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 40
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 2
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/beam/laser/heavy/shiptest_platform_beam_laser_heavylaser_sharplite
	name = "heavy laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "heavylaser"
	damage = 40
	armour_penetration = -5
	range = 50
	speed = 1 / 0.4
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 2
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = BURN
	armor_flag = LASER

/obj/projectile/beam/disabler/weak/shiptest_platform_beam_disabler_weak_sharplite
	name = "disabler beam"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "omnilaser"
	damage = 15
	armour_penetration = -20
	range = 50
	speed = 1 / 0.4
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = STAMINA
	armor_flag = ENERGY

/obj/projectile/beam/laser/shiptest_platform_beam_laser_light_sharplite
	name = "laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "sharplite_laser_light"
	damage = 15
	armour_penetration = -5
	range = 50
	speed = 1 / 0.4
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 2
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = BURN
	armor_flag = LASER

/obj/projectile/beam/laser/heavy/shiptest_platform_beam_laser_heavylaser_assault
	name = "heavy laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "heavylaser"
	damage = 40
	armour_penetration = 20
	range = 50
	speed = 1 / 0.8
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 2
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = BURN
	armor_flag = LASER

/obj/projectile/beam/pulse/shiptest_platform_beam_pulse_sharplite_turret
	name = "pulse"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "u_laser"
	damage = 40
	armour_penetration = -5
	range = 50
	speed = 1 / 0.4
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 2
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = BURN
	armor_flag = LASER

/obj/item/mecha_ammo/shiptest_clusterbang
	name = "launchable flashbang clusters"
	desc = "A box of clustered flashbangs, for use with a specialized exosuit cluster launcher. Cannot be primed by hand."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "clusterbang"
	parent_type = /obj/item/mecha_ammo/clusterbang
	rounds = 3
	direct_load = TRUE
	ammo_type = MECHA_AMMO_CLUSTERBANG

/obj/item/mecha_ammo/shiptest_flashbang
	name = "launchable flashbangs"
	desc = "A box of smooth flashbangs, for use with a large exosuit launcher. Cannot be primed by hand."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "flashbang"
	parent_type = /obj/item/mecha_ammo/flashbang
	rounds = 6
	ammo_type = MECHA_AMMO_FLASHBANG

/obj/item/mecha_ammo/shiptest_incendiary
	name = "incendiary ammo"
	desc = "A box of incendiary ammunition for use with exosuit weapons."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "incendiary"
	parent_type = /obj/item/mecha_ammo/incendiary
	rounds = 24
	ammo_type = MECHA_AMMO_INCENDIARY

/obj/item/mecha_ammo/shiptest_lmg
	name = "machine gun ammo"
	desc = "A box of linked ammunition, designed for the UMG-2 exosuit weapon."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "lmg"
	parent_type = /obj/item/mecha_ammo/lmg
	rounds = 200
	ammo_type = MECHA_AMMO_LMG

/obj/item/mecha_ammo/shiptest_lmg_tank
	name = "HMG ammo"
	desc = "A box of linked ammunition, designed for the mounted machine guns."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "lmg"
	parent_type = /obj/item/mecha_ammo
	rounds = 100
	ammo_type = "shiptest vehicle HMG ammunition"

/obj/item/mecha_ammo/shiptest_missiles_br
	name = "breaching missiles"
	desc = "A box of large missiles, ready for loading into a BRM-6 exosuit missile rack."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "missile_br"
	parent_type = /obj/item/mecha_ammo/missiles_pep
	rounds = 6
	direct_load = TRUE
	ammo_type = MECHA_AMMO_MISSILE_PEP

/obj/item/mecha_ammo/shiptest_missiles_he
	name = "anti-armor missiles"
	desc = "A box of large missiles, ready for loading into an SRM-8 exosuit missile rack."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "missile_he"
	parent_type = /obj/item/mecha_ammo/missiles_srm
	rounds = 8
	direct_load = TRUE
	ammo_type = MECHA_AMMO_MISSILE_SRM

/obj/item/mecha_ammo/shiptest_railgun_ammo
	name = "Railgun rods"
	desc = "A box of iron-tungsten rods, designed for the PR-05 exosuit weapon."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "railgun"
	parent_type = /obj/item/mecha_ammo
	rounds = 30
	ammo_type = "shiptest railgun rods"

/obj/item/mecha_ammo/shiptest_scattershot
	name = "scattershot ammo"
	desc = "A box of scaled-up buckshot, for use in exosuit shotguns."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "scattershot"
	parent_type = /obj/item/mecha_ammo/scattershot
	rounds = 24
	ammo_type = MECHA_AMMO_BUCKSHOT

/obj/item/mecha_ammo/shiptest_tank_shell
	name = "anti-armor missile"
	desc = "A large missle, intended to be loaded into a Type 207."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_ammo_32_32.dmi'
	icon_state = "srm-8"
	parent_type = /obj/item/mecha_ammo/missiles_srm
	rounds = 1
	direct_load = TRUE
	throw_range = 0
	ammo_type = MECHA_AMMO_MISSILE_SRM
	qdel_on_empty = TRUE

/obj/projectile/bullet/incendiary/fnx99/shiptest_platform_bullet_incendiary_fnx99
	name = "bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "gauss"
	damage = 25
	armour_penetration = 0
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/bullet/lmg/shiptest_platform_bullet_lmg
	name = "bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "gauss"
	damage = 25
	armour_penetration = 40
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/bullet/pellet/shiptest_platform_bullet_pellet_scattershot
	name = "bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "pellet"
	damage = 24
	armour_penetration = -20
	range = 50
	speed = 1 / 0.5
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/bullet/mime/shiptest_platform_bullet_mime
	name = "bullet"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "gauss"
	damage = 40
	armour_penetration = 0
	range = 50
	speed = 1 / 0.3
	wound_bonus = -10
	ricochets_max = 5
	ricochet_chance = 30
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BULLET

/obj/projectile/kinetic/mech/shiptest_platform_kinetic_mech
	name = "kinetic force"
	damage = 20
	armour_penetration = 0
	range = 5
	speed = 1 / 0.8
	ricochets_max = 0
	ricochet_chance = 0
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BRUTE
	armor_flag = BOMB

/obj/projectile/plasma/adv/mech/shiptest_platform_plasma_adv_mech
	name = "plasma blast"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "plasmacutter"
	damage = 10
	armour_penetration = 0
	range = 9
	speed = 1 / 0.8
	ricochets_max = 0
	ricochet_chance = 0
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 10
	damage_type = BURN
	armor_flag = BULLET

/obj/projectile/beam/pulse/heavy/shiptest_platform_beam_pulse_heavy
	name = "heavy pulse laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "pulse1_bl"
	damage = 40
	armour_penetration = -5
	range = 50
	speed = 1 / 0.8
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	stamina = 0
	eyeblur = 2
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	light_range = 1.5
	light_power = 1
	dismemberment = 0
	damage_type = BURN
	armor_flag = LASER

/obj/projectile/energy/tesla_cannon/shiptest_platform_energy_tesla_cannon
	name = "tesla orb"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi'
	icon_state = "tesla_projectile"
	damage = 15
	armour_penetration = 0
	range = 50
	speed = 1 / 0.8
	ricochets_max = 0
	ricochet_chance = 0
	stamina = 0
	eyeblur = 0
	paralyze = 0
	knockdown = 0
	jitter = 0
	hitscan = FALSE
	dismemberment = 0
	damage_type = BURN
	armor_flag = ENERGY
