// 7mm (SAW)
// BUBBER BUFFS modular_zubbers\code\modules\projectiles\projectile\bullets\lmg.dm
/datum/acoustic_soundbank/soundbank_7mm
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_far_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 44
	tail_range = 4
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_7mm_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 32
	tail_range = 3
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/m7mm
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_7mm
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_7mm_suppressed
	name = "7mm bullet casing"
	desc = "A 7mm bullet casing."
	icon_state = "762-casing"
	caliber = CALIBER_A7MM
	projectile_type = /obj/projectile/bullet/a7mm

/obj/item/ammo_casing/m7mm/ap
	name = "7mm armor-piercing bullet casing"
	desc = "A 7mm bullet casing designed with a hardened-tipped core to help penetrate armored targets."
	projectile_type = /obj/projectile/bullet/a7mm/ap

/obj/item/ammo_casing/m7mm/hollow
	name = "7mm hollow-point bullet casing"
	desc = "A 7mm bullet casing designed to cause more damage to unarmored targets."
	projectile_type = /obj/projectile/bullet/a7mm/hp

/obj/item/ammo_casing/m7mm/incen
	name = "7mm incendiary bullet casing"
	desc = "A 7mm bullet casing designed with a chemical-filled capsule on the tip that when burst, reacts with the atmosphere to produce a fireball, engulfing the target in flames."
	projectile_type = /obj/projectile/bullet/incendiary/a7mm

/obj/item/ammo_casing/m7mm/match
	name = "7mm match bullet casing"
	desc = "A 7mm bullet casing manufactured to unfailingly high standards, you could pull off some cool trickshots with this."
	projectile_type = /obj/projectile/bullet/a7mm/match

/obj/item/ammo_casing/m7mm/bouncy
	name = "7mm rubber bullet casing"
	desc = "A 7mm rubber bullet casing manufactured to unfailingly disastrous standards, you could piss off a lot of people spraying this down a hallway."
	projectile_type = /obj/projectile/bullet/a7mm/bouncy
