// .50 (Sniper)

/datum/acoustic_soundbank/soundbank_50bmg
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_urban_town_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_far_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 53
	tail_range = 4
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_50bmg_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 38
	tail_range = 3
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/p50
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_50bmg
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_50bmg_suppressed
	name = ".50 BMG bullet casing"
	desc = "A .50 BMG bullet casing."
	caliber = CALIBER_50BMG
	projectile_type = /obj/projectile/bullet/p50
	icon_state = ".50"
	newtonian_force = 1.5

/obj/item/ammo_casing/p50/surplus
	name = ".50 BMG surplus bullet casing"
	desc = "A .50 BMG surplus bullet casing."
	projectile_type = /obj/projectile/bullet/p50/surplus

/obj/item/ammo_casing/p50/disruptor
	name = ".50 BMG disruptor bullet casing"
	desc = "A .50 BMG disruptor bullet casing."
	projectile_type = /obj/projectile/bullet/p50/disruptor
	icon_state = ".50disruptor"

/obj/item/ammo_casing/p50/incendiary
	name = ".50 BMG incendiary bullet casing"
	desc = "A .50 BMG incendiary bullet casing."
	projectile_type = /obj/projectile/bullet/p50/incendiary

/obj/item/ammo_casing/p50/penetrator
	name = ".50 BMG penetrator round bullet casing"
	desc = "A .50 BMG penetrator round casing."
	projectile_type = /obj/projectile/bullet/p50/penetrator

/obj/item/ammo_casing/p50/marksman
	name = ".50 BMG marksman round bullet casing"
	desc = "A .50 caliber marksman round casing."
	projectile_type = /obj/projectile/bullet/p50/marksman

// Lahti 20x138mm rifle ammo //

/datum/acoustic_soundbank/soundbank_20x138
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_urban_town_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_far_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/noise_field_close_end_02.ogg',
	)
	tail_volume = 57
	tail_range = 4
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_20x138_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 41
	tail_range = 3
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/mm20x138
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_20x138
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_20x138_suppressed
	name = "20x138mm bullet casing"
	desc = "A 20x138mm bullet casing."
	caliber = CALIBER_50BMG
	projectile_type = /obj/projectile/bullet/mm20x138
	icon_state = ".50"
	newtonian_force = 1.5
