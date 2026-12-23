// 4.6x30mm (Autorifles)

/datum/acoustic_soundbank/soundbank_46x30
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_mid_02.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/tail_urban_town_mid_04.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_close_01.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_far_03.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 33
	tail_range = 3
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_46x30_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 24
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/c46x30mm
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_46x30
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_46x30_suppressed
	name = "4.6x30mm bullet casing"
	desc = "A 4.6x30mm bullet casing."
	caliber = CALIBER_46X30MM
	projectile_type = /obj/projectile/bullet/c46x30mm

/obj/item/ammo_casing/c46x30mm/ap
	name = "4.6x30mm armor-piercing bullet casing"
	desc = "A 4.6x30mm armor-piercing bullet casing."
	projectile_type = /obj/projectile/bullet/c46x30mm/ap

/obj/item/ammo_casing/c46x30mm/inc
	name = "4.6x30mm incendiary bullet casing"
	desc = "A 4.6x30mm incendiary bullet casing."
	projectile_type = /obj/projectile/bullet/incendiary/c46x30mm

// .45 (M1911 + C20r)

/datum/acoustic_soundbank/soundbank_45
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_urban_town_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_close_01.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/noise_field_close_end_02.ogg',
	)
	tail_volume = 37
	tail_range = 3
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_45_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 27
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/c45
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_45
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_45_suppressed
	name = ".45 bullet casing"
	desc = "A .45 bullet casing."
	caliber = CALIBER_45
	projectile_type = /obj/projectile/bullet/c45

/obj/item/ammo_casing/c45/spent
	projectile_type = null

/obj/item/ammo_casing/c45/ap
	name = ".45 armor-piercing bullet casing"
	desc = "A .45 bullet casing."
	projectile_type = /obj/projectile/bullet/c45/ap

/obj/item/ammo_casing/c45/hp
	name = ".45 hollow point bullet casing"
	desc = "A .45 bullet casing."
	projectile_type = /obj/projectile/bullet/c45/hp

/obj/item/ammo_casing/c45/inc
	name = ".45 incendiary bullet casing"
	desc = "A .45 bullet casing."
	projectile_type = /obj/projectile/bullet/incendiary/c45

/obj/item/ammo_casing/c45/reaper
	name = ".45 reaper bullet casing"
	desc = "A .45 reaper bullet casing."
	projectile_type = /obj/projectile/bullet/c45/reaper
