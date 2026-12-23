/obj/projectile/kinetic/miner/shiptest_weak
	name = "kinetic force"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "ka_tracer"
	damage = 15
	damage_type = BRUTE
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.9
	armour_penetration = 0
	jitter = 0
	eyeblur = 0

/obj/projectile/temp/shiptest_basilisk
	name = "freezing blast"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "ice_2"
	damage = 0
	damage_type = BURN
	speed = 1 / 0.8
	range = 50
	armour_penetration = 0
	jitter = 0
	eyeblur = 0
	temperature = -25

/obj/projectile/temp/shiptest_basilisk/heated
	name = "energy blast"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "chronobolt"
	damage = 40
	damage_type = BRUTE
	speed = 1 / 0.8
	range = 50
	armour_penetration = 0
	jitter = 0
	eyeblur = 0
	temperature = 0

/obj/projectile/temp/shiptest_basilisk/ice
	name = "ice blast"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "ice_2"
	damage = 10
	damage_type = BURN
	speed = 1 / 0.8
	range = 50
	armour_penetration = 0
	jitter = 0
	eyeblur = 0
	temperature = -75

/obj/projectile/temp/shiptest_basilisk/super
	name = "freezing blast"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "ice_2"
	damage = 5
	damage_type = BURN
	speed = 1 / 0.8
	range = 50
	armour_penetration = 0
	jitter = 0
	eyeblur = 0
	temperature = -50

/obj/projectile/neurotoxin/shiptest_spit
	name = "neurotoxin"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "toxin"
	damage = 30
	damage_type = BRUTE
	speed = 1 / 0.8
	range = 50
	armour_penetration = 0
	jitter = 5
	eyeblur = 10

/obj/projectile/shiptest_claw_spike
	name = "claw's spike"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "crystal_shard"
	damage = 15
	damage_type = BRUTE
	speed = 1 / 4
	range = 50
	armour_penetration = 25
	jitter = 0
	eyeblur = 0

/obj/projectile/shiptest_goliath_shard
	name = "Crystalline Shard"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "crystal_shard"
	damage = 25
	damage_type = BRUTE
	speed = 1 / 3
	range = 14
	armour_penetration = 0
	jitter = 0
	eyeblur = 0

/obj/projectile/shiptest_goliath_shard/legion
	name = "Crystalline Shard"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_projectile_32_32.dmi'
	icon_state = "crystal_shard"
	damage = 6
	damage_type = BRUTE
	speed = 1 / 3
	range = 2
	armour_penetration = 0
	jitter = 0
	eyeblur = 0

/obj/projectile/shiptest_goliath_shard/crusher
	name = "Crystalline Shard"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "crystal_shard"
	damage = 25
	damage_type = BRUTE
	speed = 1 / 3
	range = 50
	armour_penetration = 0
	jitter = 0
	eyeblur = 0

/obj/projectile/shiptest_roach_spit
	name = "Glowing bile"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "goo_proj"
	damage = 15
	speed = 1 / 0.8
	range = 50
	armour_penetration = 0
	jitter = 0
	eyeblur = 0
	damage_type = BURN
	armor_flag = BIO

/obj/projectile/bullet/shiptest_chaos_bomb
	name = "bolter bullet"
	desc = "Oh god oh fu..."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "bolter"
	damage = 20
	damage_type = BRUTE
	range = 50
	armour_penetration = 0
	jitter = 0
	eyeblur = 0

/obj/projectile/bullet/shiptest_chaos_bomb/blood
	name = "blood bolt"
	desc = "Oh god oh fu..."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "mini_leaper"
	damage = 10
	damage_type = BRUTE
	range = 50
	armour_penetration = 0
	jitter = 0
	eyeblur = 0
	nondirectional_sprite = TRUE

/obj/projectile/bullet/shiptest_mining_bomb
	name = "mining bomb"
	desc = "A bomb. Why are you examining this?"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "mine_bomb"
	damage = 0
	damage_type = BRUTE
	range = 6
	armour_penetration = 0
	jitter = 0
	eyeblur = 0
	light_range = 1
	light_power = 1
	light_color = COLOR_LIGHT_ORANGE

/obj/projectile/beam/laser/shiptest_megabot
	name = "laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "sharplite_laser_heavy"
	damage = 25
	damage_type = BURN
	speed = 1 / 0.8
	range = 50
	armour_penetration = 20
	jitter = 0
	eyeblur = 2

/obj/projectile/beam/laser/shiptest_megabot/nanotrasen
	name = "laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "sl_laser_heavy"
	damage = 25
	damage_type = BURN
	speed = 1 / 0.8
	range = 50
	armour_penetration = 20
	jitter = 0
	eyeblur = 2

/obj/projectile/beam/laser/shiptest_megabot/nanotrasen/burst
	name = "laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "sl_laser_heavy"
	damage = 25
	damage_type = BURN
	speed = 1 / 0.8
	range = 50
	armour_penetration = 20
	jitter = 0
	eyeblur = 2

/obj/item/ammo_casing/energy/shiptest/megabot/assault_sharplite
	projectile_type = /obj/projectile/beam/laser/shiptest_megabot
	e_cost = 666
	delay = 2
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'

/obj/item/ammo_casing/energy/shiptest/megabot/assault_sharplite/burst
	projectile_type = /obj/projectile/beam/laser/shiptest_megabot
	e_cost = 666
	delay = 2
	pellets = 3
	variance = 25
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'

/obj/item/ammo_casing/energy/shiptest/megabot/nanotrasen_assault
	projectile_type = /obj/projectile/beam/laser/shiptest_megabot/nanotrasen
	e_cost = 500
	delay = 0.3 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/item/ammo_casing/energy/shiptest/megabot/nanotrasen_assault/burst
	projectile_type = /obj/projectile/beam/laser/shiptest_megabot/nanotrasen
	e_cost = 500
	delay = 0.3 SECONDS
	pellets = 3
	variance = 25
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/machinery/porta_turret/shiptest/megabot_sharplite
	name = "Sharplite Megabot laser test fixture"
	desc = "A test firing mount for the Shiptest Megabot laser and burst modes."
	base_icon_state = "standard"
	stun_projectile = /obj/projectile/beam/laser/shiptest_megabot
	lethal_projectile = /obj/projectile/beam/laser/shiptest_megabot
	shiptest_burst_size = 3
	shiptest_burst_delay = 3
	shiptest_spread = 25

/obj/item/shiptest_turret_kit/megabot_sharplite
	name = "Sharplite Megabot laser test fixture"
	turret_type = /obj/machinery/porta_turret/shiptest/megabot_sharplite

/obj/machinery/porta_turret/shiptest/megabot_nanotrasen
	name = "Nanotrasen Megabot laser test fixture"
	desc = "A test firing mount for the Shiptest Megabot laser and burst modes."
	base_icon_state = "standard"
	stun_projectile = /obj/projectile/beam/laser/shiptest_megabot/nanotrasen
	lethal_projectile = /obj/projectile/beam/laser/shiptest_megabot/nanotrasen
	shiptest_burst_size = 3
	shiptest_burst_delay = 3
	shiptest_spread = 25

/obj/item/shiptest_turret_kit/megabot_nanotrasen
	name = "Nanotrasen Megabot laser test fixture"
	turret_type = /obj/machinery/porta_turret/shiptest/megabot_nanotrasen

/obj/item/mod/module/shiptest_mining_bomb
	name = "MOD mining bomb module"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi'
	icon_state = "mine_bomb_module"
