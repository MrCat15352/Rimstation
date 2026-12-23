// Junk

/datum/acoustic_soundbank/soundbank_junk
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/tail_urban_town_mid_04.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/noise_field_close_end_02.ogg',
	)
	tail_volume = 26
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_junk_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 19
	tail_range = 1
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/junk
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_junk
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_junk_suppressed
	name = "improvised junk round"
	desc = "What is in the shell? Shoot it to find out."
	icon_state = "improvshell"
	caliber = CALIBER_JUNK
	projectile_type = /obj/projectile/bullet/junk
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 2, /datum/material/glass = SMALL_MATERIAL_AMOUNT)

// Junk Shell Spawner; used to spawn in our random shells upon crafting

/obj/effect/spawner/random/junk_shell
	name = "junk shell spawner"
	desc = "Bullet. Bullet Bullet."
	icon_state = "junkround"
	loot = list(
		/obj/item/ammo_casing/junk = 50,
		/obj/item/ammo_casing/junk/incendiary = 20,
		/obj/item/ammo_casing/junk/shock = 20,
		/obj/item/ammo_casing/junk/hunter = 20,
		/obj/item/ammo_casing/junk/ants = 20,
		/obj/item/ammo_casing/junk/phasic = 5,
		/obj/item/ammo_casing/junk/ripper = 5,
		/obj/item/ammo_casing/junk/reaper = 1,
	)

/obj/item/ammo_casing/junk/incendiary
	projectile_type = /obj/projectile/bullet/incendiary/fire/junk

/obj/item/ammo_casing/junk/ants
	projectile_type = /obj/projectile/bullet/dart/ants

/obj/item/ammo_casing/junk/phasic
	projectile_type = /obj/projectile/bullet/junk/phasic

/obj/item/ammo_casing/junk/shock
	projectile_type = /obj/projectile/bullet/junk/shock

/obj/item/ammo_casing/junk/hunter
	projectile_type = /obj/projectile/bullet/junk/hunter

/obj/item/ammo_casing/junk/ripper
	projectile_type = /obj/projectile/bullet/junk/ripper

/obj/item/ammo_casing/junk/reaper
	projectile_type = /obj/projectile/bullet/junk/reaper
