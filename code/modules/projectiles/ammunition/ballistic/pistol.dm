// 10mm

/datum/acoustic_soundbank/soundbank_10mm
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_mid_02.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_urban_town_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_far_03.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 36
	tail_range = 3
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_10mm_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 26
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/c10mm
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_10mm
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_10mm_suppressed
	name = "10mm bullet casing"
	desc = "A 10mm bullet casing."
	caliber = CALIBER_10MM
	projectile_type = /obj/projectile/bullet/c10mm
	newtonian_force = 0.75

/obj/item/ammo_casing/c10mm/ap
	name = "10mm armor-piercing bullet casing"
	desc = "A 10mm armor-piercing bullet casing."
	projectile_type = /obj/projectile/bullet/c10mm/ap

/obj/item/ammo_casing/c10mm/hp
	name = "10mm hollow-point bullet casing"
	desc = "A 10mm hollow-point bullet casing."
	projectile_type = /obj/projectile/bullet/c10mm/hp

/obj/item/ammo_casing/c10mm/fire
	name = "10mm incendiary bullet casing"
	desc = "A 10mm incendiary bullet casing."
	projectile_type = /obj/projectile/bullet/incendiary/c10mm

// 9mm (Makarov, Stechkin APS)

/datum/acoustic_soundbank/soundbank_9mm
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_mid_02.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/tail_urban_town_mid_04.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_close_01.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/noise_field_close_end_02.ogg',
	)
	tail_volume = 31
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_9mm_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 22
	tail_range = 1
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/c9mm
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_9mm
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_9mm_suppressed
	name = "9mm bullet casing"
	desc = "A 9mm bullet casing."
	caliber = CALIBER_9MM
	projectile_type = /obj/projectile/bullet/c9mm
	newtonian_force = 0.75
//BUBBERSTAION ADDITION
/obj/item/ammo_casing/c9mm/security
	name = "9mm bullet Security casing"
	desc = "A 9mm bullet Security casing."
	caliber = CALIBER_9MM
	projectile_type = /obj/projectile/bullet/c9mm/security
	newtonian_force = 0.75
// BUBBBER EDIT END
/obj/item/ammo_casing/c9mm/ap
	name = "9mm armor-piercing bullet casing"
	desc = "A 9mm armor-piercing bullet casing."
	projectile_type =/obj/projectile/bullet/c9mm/ap

/obj/item/ammo_casing/c9mm/hp
	name = "9mm hollow-point bullet casing"
	desc = "A 9mm hollow-point bullet casing."
	projectile_type = /obj/projectile/bullet/c9mm/hp

/obj/item/ammo_casing/c9mm/fire
	name = "9mm incendiary bullet casing"
	desc = "A 9mm incendiary bullet casing."
	projectile_type = /obj/projectile/bullet/incendiary/c9mm

// .50AE (Desert Eagle)

/datum/acoustic_soundbank/soundbank_50ae
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_urban_town_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_close_01.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_far_03.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 45
	tail_range = 3
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_50ae_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 32
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/a50ae
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_50ae
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_50ae_suppressed
	name = ".50AE bullet casing"
	desc = "A .50AE bullet casing."
	caliber = CALIBER_50AE
	projectile_type = /obj/projectile/bullet/a50ae

// .160 Smart (Abielle smartgun)

/datum/acoustic_soundbank/soundbank_160smart
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_mid_02.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_urban_town_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/noise_field_close_end_02.ogg',
	)
	tail_volume = 32
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_160smart_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 23
	tail_range = 1
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/c160smart
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_160smart
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_160smart_suppressed
	name = ".160 smart bullet casing"
	desc = "A .160 smart bullet with a small charge of booster propellant at the bottom."
	icon_state = "smartgun_casing"
	caliber = CALIBER_160SMART
	projectile_type = /obj/projectile/bullet/c160smart
	/// How many tiles away should we check for smart auto-locking
	var/auto_lock_range = 2

/obj/item/ammo_casing/c160smart/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)

/obj/item/ammo_casing/c160smart/ready_proj(atom/target, mob/living/user, quiet, zone_override, atom/fired_from)
	. = ..()
	if(!isturf(target))
		loaded_projectile.set_homing_target(target)
		new /obj/effect/temp_visual/smartgun_target(get_turf(target))
	else
		var/atom/aimbot_target = locate(/mob/living) in range(auto_lock_range, target)
		if(aimbot_target)
			loaded_projectile.set_homing_target(aimbot_target)
			new /obj/effect/temp_visual/smartgun_target(get_turf(aimbot_target))

/obj/effect/temp_visual/smartgun_target
	name = "smartgun target reticle"
	desc = "A holographic crosshair that probably means you should start running."
	icon_state = "launchpad_pull"
	duration = 0.25 SECONDS
