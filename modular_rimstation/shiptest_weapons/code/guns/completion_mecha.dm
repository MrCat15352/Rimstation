/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/carbine/shiptest_carbine
	name = "\improper FNX-99 \"Phoenix\" Exosuit Carbine"
	desc = "A weapon for combat exosuits. Shoots incendiary bullets."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/carbine
	equip_cooldown = 10
	projectiles_cache = 0
	projectiles_cache_max = 48
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectiles = 24
	projectile = /obj/projectile/bullet/incendiary/fnx99/shiptest_platform_bullet_incendiary_fnx99
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/shot.ogg'
	ammo_type = MECHA_AMMO_INCENDIARY
	icon_state = "mecha_carbine"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/banana_mortar/shiptest_banana_mortar
	name = "banana mortar"
	desc = "Equipment for clown exosuits. Launches banana peels."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/banana_mortar
	equip_cooldown = 20
	projectiles_cache = 0
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	missile_speed = 1.5
	missile_range = 30
	diags_first = FALSE
	projectile = /obj/item/grown/bananapeel
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/bikehorn.ogg'
	icon_state = "mecha_bananamrtr"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/banana_mortar/bombanana/shiptest_bombanana
	name = "bombanana mortar"
	desc = "Equipment for clown exosuits. Launches exploding banana peels."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/banana_mortar/bombanana
	equip_cooldown = 20
	projectiles_cache = 0
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	missile_speed = 1.5
	missile_range = 30
	diags_first = FALSE
	projectile = /obj/item/grown/bananapeel/bombanana
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/bikehorn.ogg'
	icon_state = "mecha_bananamrtr"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/flashbang/shiptest_flashbang
	name = "\improper SGL-6 grenade launcher"
	desc = "A weapon for combat exosuits. Launches primed flashbangs."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/flashbang
	equip_cooldown = 60
	projectiles_cache = 0
	projectiles_cache_max = 24
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	missile_speed = 1.5
	missile_range = 30
	diags_first = FALSE
	projectile = /obj/item/grenade/flashbang
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/grenade_launch.ogg'
	ammo_type = MECHA_AMMO_FLASHBANG
	icon_state = "mecha_grenadelnchr"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/flashbang/clusterbang/shiptest_clusterbang
	name = "\improper SOB-3 grenade launcher"
	desc = "A weapon for combat exosuits. Launches primed clusterbangs. You monster."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/flashbang/clusterbang
	equip_cooldown = 90
	projectiles_cache = 0
	projectiles_cache_max = 0
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	missile_speed = 1.5
	missile_range = 30
	disabledreload = TRUE
	diags_first = FALSE
	projectile = /obj/item/grenade/clusterbuster
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/grenade_launch.ogg'
	ammo_type = MECHA_AMMO_CLUSTERBANG
	icon_state = "mecha_grenadelnchr"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/flashbang/tearstache/shiptest_tearstache
	name = "\improper HONKeR-6 grenade launcher"
	desc = "A weapon for combat exosuits. Launches primed tear-stache grenades."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/flashbang/tearstache
	equip_cooldown = 60
	projectiles_cache = 0
	projectiles_cache_max = 24
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	missile_speed = 1.5
	missile_range = 30
	diags_first = FALSE
	projectile = /obj/item/grenade/chem_grenade/teargas/moustache
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/grenade_launch.ogg'
	ammo_type = MECHA_AMMO_FLASHBANG
	icon_state = "mecha_grenadelnchr"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/mousetrap_mortar/shiptest_mousetrap_mortar
	name = "mousetrap mortar"
	desc = "Equipment for clown exosuits. Launches armed mousetraps."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/mousetrap_mortar
	equip_cooldown = 10
	projectiles_cache = 0
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	missile_speed = 1.5
	missile_range = 30
	diags_first = FALSE
	projectile = /obj/item/assembly/mousetrap/armed
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/bikehorn.ogg'
	icon_state = "mecha_mousetrapmrtr"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/punching_glove/shiptest_punching_glove
	name = "\improper Oingo Boingo Punch-face"
	desc = "Equipment for clown exosuits. Delivers fun right to your face!"
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/punching_glove
	equip_cooldown = 20
	energy_drain = 250
	projectiles_cache = 0
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	missile_speed = 2
	missile_range = 5
	diags_first = TRUE
	projectile = /obj/item/punching_glove
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/bikehorn.ogg'
	icon_state = "mecha_punching_glove"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/lmg/shiptest_lmg
	name = "\improper UMG-2 Mounted Machine Gun"
	desc = "A weapon for combat exosuits. A fully automatic mounted machine gun with an impressive rate of fire and capacity."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/lmg
	equip_cooldown = 2
	projectiles_cache = 0
	projectiles_cache_max = 200
	projectiles_per_shot = 1
	variance = 6
	randomspread = TRUE
	projectile_delay = 0
	projectiles = 50
	projectile = /obj/projectile/bullet/lmg/shiptest_platform_bullet_lmg
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/shot.ogg'
	ammo_type = MECHA_AMMO_LMG
	icon_state = "mecha_uac2"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/lmg/shiptest_mounted
	name = "\improper Mounted Heavy Machine Gun"
	desc = "A heavy calibre machine gun commonly used by motorized forces, famed for it's ability to give people on the recieving end more holes than normal. It is modified to be attached to vehicles"
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/lmg
	equip_cooldown = 1 SECONDS
	projectiles_cache = 100
	projectiles_cache_max = 100
	projectiles_per_shot = 1
	variance = 6
	randomspread = TRUE
	projectile_delay = 0
	projectiles = 100
	projectile = /obj/projectile/bullet/lmg/shiptest_platform_bullet_lmg
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/hmg.ogg'
	ammo_type = "shiptest vehicle HMG ammunition"
	icon_state = "mecha_uac2"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack/shiptest_missile_rack
	name = "\improper SRM-8 missile rack"
	desc = "A weapon for combat exosuits. Launches light explosive missiles."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack
	equip_cooldown = 60
	projectiles_cache = 0
	projectiles_cache_max = 0
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	disabledreload = TRUE
	projectiles = 8
	projectile = /obj/projectile/bullet/rocket/shiptest/he
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'
	ammo_type = MECHA_AMMO_MISSILE_SRM
	icon_state = "mecha_missilerack"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack/breaching/shiptest_breaching
	name = "\improper BRM-6 missile rack"
	desc = "A weapon for combat exosuits. Launches low-explosive breaching missiles designed to explode only when striking a sturdy target."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack/breaching
	equip_cooldown = 60
	projectiles_cache = 0
	projectiles_cache_max = 0
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	disabledreload = TRUE
	projectiles = 6
	projectile = /obj/projectile/bullet/rocket/shiptest_breaching
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'
	ammo_type = MECHA_AMMO_MISSILE_PEP
	icon_state = "mecha_missilerack_six"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack/shiptest_tank
	name = "\improper tank gun"
	desc = "A long barreled cannon modified to shoot rockets."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack
	equip_cooldown = 60
	projectiles_cache = 0
	projectiles_cache_max = 0
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	disabledreload = TRUE
	projectiles = 8
	projectile = /obj/projectile/bullet/rocket/shiptest/he
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/tank_cannon.ogg'
	ammo_type = MECHA_AMMO_MISSILE_SRM
	icon_state = "mecha_missilerack"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/scattershot/shiptest_scattershot
	name = "\improper LBX-10 \"Scattershot\" Heavy Shotgun"
	desc = "A weapon for combat exosuits. Shoots a spread of pellets."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/scattershot
	equip_cooldown = 10
	projectiles_cache = 0
	projectiles_cache_max = 48
	projectiles_per_shot = 8
	variance = 25
	randomspread = FALSE
	projectile_delay = 0
	projectiles = 24
	projectile = /obj/projectile/bullet/pellet/shiptest_platform_bullet_pellet_scattershot
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/shot.ogg'
	ammo_type = MECHA_AMMO_BUCKSHOT
	icon_state = "mecha_scatter"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/silenced/shiptest_silenced
	name = "\improper S.H.H. \"Quietus\" Carbine"
	desc = "A weapon for combat exosuits. A mime invention, field tests have shown that targets cannot even scream before going down."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/ballistic/silenced
	equip_cooldown = 30
	projectiles_cache = 0
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectiles = 6
	projectile = /obj/projectile/bullet/mime/shiptest_platform_bullet_mime
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_shot_suppressed.ogg'
	icon_state = "mecha_mime"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/energy/laser/shiptest_carbine
	name = "\improper CH-PS \"Downpour\" energy carbine"
	desc = "A weapon for combat exosuits. A rapid fire energy carbine with both lethal and disabler modes."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/energy/laser
	equip_cooldown = 2
	energy_drain = 30
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectile = /obj/projectile/beam/laser/shiptest_support_beam_laser
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/laser.ogg'
	icon_state = "mecha_laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/energy/ion/shiptest_ion
	name = "\improper MKIV ion heavy cannon"
	desc = "A weapon for combat exosuits. Shoots technology-disabling ion beams. Don't catch yourself in the blast!"
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/energy/ion
	equip_cooldown = 20
	energy_drain = 120
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectile = /obj/projectile/ion/shiptest_support_ion
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/laser.ogg'
	icon_state = "mecha_ion"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/energy/laser/shiptest_laser
	name = "\improper CH-LC \"Solaris\" beam sniper"
	desc = "A weapon for combat exosuits. Shoots long range heavy beam lasers."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/energy/laser
	equip_cooldown = 30
	energy_drain = 1000
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectile = /obj/projectile/beam/emitter/hitscan/shiptest_support_beam_emitter_hitscan
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'
	icon_state = "mecha_laser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/energy/mecha_kineticgun/shiptest_mecha_kineticgun
	name = "Exosuit Proto-kinetic Accelerator"
	desc = "An exosuit-mounted mining tool that does increased damage in low pressure. Drawing from an onboard power source allows it to project further than the handheld version."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/energy/mecha_kineticgun
	equip_cooldown = 10
	energy_drain = 30
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectile = /obj/projectile/kinetic/mech/shiptest_platform_kinetic_mech
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/kenetic_accel.ogg'
	icon_state = "mecha_kineticgun"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/energy/plasma/shiptest_plasma
	name = "217-D Heavy Plasma Cutter"
	desc = "A device that shoots resonant plasma bursts at extreme velocity. The blasts are capable of crushing rock and demolishing solid obstacles."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/energy/plasma
	equip_cooldown = 10
	energy_drain = 30
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectile = /obj/projectile/plasma/adv/mech/shiptest_platform_plasma_adv_mech
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	icon_state = "mecha_plasmacutter"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/energy/pulse/shiptest_pulse
	name = "eZ-13 MK2 heavy pulse rifle"
	desc = "A scoped weapon for combat exosuits. Shoots powerful destructive blasts capable of demolishing obstacles."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/energy/pulse
	equip_cooldown = 4
	energy_drain = 120
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectile = /obj/projectile/beam/pulse/heavy/shiptest_platform_beam_pulse_heavy
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/marauder.ogg'
	icon_state = "mecha_pulse"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/energy/taser/shiptest_taser
	name = "\improper PBT \"Pacifier\" mounted taser"
	desc = "A weapon for combat exosuits. Shoots non-lethal stunning electrodes."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/energy/taser
	equip_cooldown = 8
	energy_drain = 20
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectile = /obj/projectile/energy/electrode/shiptest_support_energy_electrode
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/taser.ogg'
	icon_state = "mecha_taser"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/energy/tesla/shiptest_tesla
	name = "\improper MKI Tesla Cannon"
	desc = "A weapon for combat exosuits. Fires bolts of electricity similar to the experimental tesla engine."
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/energy/tesla
	equip_cooldown = 35
	energy_drain = 500
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	projectile = /obj/projectile/energy/tesla_cannon/shiptest_platform_energy_tesla_cannon
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/lightningbolt.ogg'
	icon_state = "mecha_ion"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'

/obj/item/mecha_parts/mecha_equipment/weapon/honker/shiptest_honker
	name = "\improper HoNkER BlAsT 5000"
	desc = "Equipment for clown exosuits. Spreads fun and joy to everyone around. Honk!"
	parent_type = /obj/item/mecha_parts/mecha_equipment/weapon/honker
	equip_cooldown = 150
	energy_drain = 200
	projectiles_per_shot = 1
	variance = 0
	randomspread = FALSE
	projectile_delay = 0
	icon_state = "mecha_honker"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_mecha_weapons_32_32.dmi'
