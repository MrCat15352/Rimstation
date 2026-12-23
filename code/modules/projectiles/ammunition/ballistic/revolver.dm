// .357 (Syndie Revolver)

/datum/acoustic_soundbank/soundbank_357
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_far_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_large_close_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 44
	tail_range = 3
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_357_suppressed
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

/obj/item/ammo_casing/c357
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_357
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_357_suppressed
	name = ".357 bullet casing"
	desc = "A .357 bullet casing."
	caliber = CALIBER_357
	projectile_type = /obj/projectile/bullet/c357
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3)

/obj/item/ammo_casing/c357/spent
	projectile_type = null

/obj/item/ammo_casing/c357/match
	name = ".357 match bullet casing"
	desc = "A .357 bullet casing, manufactured to exceedingly high standards."
	projectile_type = /obj/projectile/bullet/c357/match

/obj/item/ammo_casing/c357/phasic
	name = ".357 phasic bullet casing"
	projectile_type = /obj/projectile/bullet/c357/phasic

/obj/item/ammo_casing/c357/heartseeker
	name = ".357 heartseeker bullet casing"
	projectile_type = /obj/projectile/bullet/c357/heartseeker

/obj/item/ammo_casing/c357/heartseeker/ready_proj(atom/target, mob/living/user, quiet, zone_override, atom/fired_from)
	. = ..()
	if(!isturf(target))
		loaded_projectile.set_homing_target(target)

// 7.62x38mmR (Nagant Revolver)

/datum/acoustic_soundbank/soundbank_762x38r
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/tail_urban_town_mid_04.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_city_close_01.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/noise_field_close_end_02.ogg',
	)
	tail_volume = 29
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_762x38r_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 21
	tail_range = 1
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/n762
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_762x38r
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_762x38r_suppressed
	name = "7.62x38mmR bullet casing"
	desc = "A 7.62x38mmR bullet casing."
	caliber = CALIBER_N762
	projectile_type = /obj/projectile/bullet/n762

// .38 (Detective's Gun)

/datum/acoustic_soundbank/soundbank_38
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_urban_town_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_mid_02.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/noise_field_close_end_02.ogg',
	)
	tail_volume = 25
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_38_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 18
	tail_range = 1
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/c38
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_38
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_38_suppressed
	name = ".38 bullet casing"
	desc = "A .38 bullet casing."
	caliber = CALIBER_38
	projectile_type = /obj/projectile/bullet/c38
	/// Used for icon building for things like speedloaders and the like to determine what kind of sprite this casing uses. Actually accepts any string, just make sure there is a matching positional sprite in _/icons/obj/weapons/guns/ammo.dmi.
	var/lead_or_laser = "lead"

/obj/item/ammo_casing/c38/trac
	name = ".38 TRAC bullet casing"
	desc = "A .38 \"TRAC\" bullet casing."
	projectile_type = /obj/projectile/bullet/c38/trac

/obj/item/ammo_casing/c38/match
	name = ".38 Match bullet casing"
	desc = "A .38 bullet casing, manufactured to exceedingly high standards."
	projectile_type = /obj/projectile/bullet/c38/match

/obj/item/ammo_casing/c38/match/bouncy
	name = ".38 Rubber bullet casing"
	desc = "A .38 rubber bullet casing, manufactured to exceedingly bouncy standards."
	projectile_type = /obj/projectile/bullet/c38/match/bouncy
	harmful = FALSE //SKYRAT EDIT ADDITION

/obj/item/ammo_casing/c38/match/true
	name = ".38 True Strike bullet casing"
	desc = "A .38 True Strike bullet casing."
	projectile_type = /obj/projectile/bullet/c38/match/true

/obj/item/ammo_casing/c38/dumdum
	name = ".38 DumDum bullet casing"
	desc = "A .38 DumDum bullet casing."
	projectile_type = /obj/projectile/bullet/c38/dumdum

/obj/item/ammo_casing/c38/hotshot
	name = ".38 Hot Shot bullet casing"
	desc = "A .38 Hot Shot bullet casing."
	projectile_type = /obj/projectile/bullet/c38/hotshot

/obj/item/ammo_casing/c38/iceblox
	name = ".38 Iceblox bullet casing"
	desc = "A .38 Iceblox bullet casing."
	projectile_type = /obj/projectile/bullet/c38/iceblox

/obj/item/ammo_casing/c38/flare
	name = ".38 flare casing"
	desc = "A .38 flare casing."
	icon_state = "sL-casing"
	projectile_type = /obj/projectile/beam/laser/flare
	lead_or_laser = "laser"

//gatfruit
/datum/acoustic_soundbank/soundbank_pea
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/tail_urban_town_mid_04.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_mid_02.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/noise_field_close_end_02.ogg',
	)
	tail_volume = 18
	tail_range = 1
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_pea_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 14
	tail_range = 1
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/pea
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_pea
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_pea_suppressed
	name = "pea bullet casing"
	desc = "A bizarre pea bullet."
	caliber = CALIBER_PEA
	icon_state = "pea"
	projectile_type = /obj/projectile/bullet/pea
	/// Damage we achieve at 100 potency
	var/max_damage = 15
	/// Damage set by the plant
	var/damage = 15 //max potency, is set

/obj/item/ammo_casing/pea/Initialize(mapload)
	. = ..()
	create_reagents(60, SEALED_CONTAINER)

/obj/item/ammo_casing/pea/ready_proj(atom/target, mob/living/user, quiet, zone_override, atom/fired_from)
	. = ..()
	if(isnull(loaded_projectile))
		return
	loaded_projectile.damage = damage

/obj/item/ammo_casing/pea/attack_self(mob/user)
	. = ..()
	if(isnull(loaded_projectile))
		return
	var/obj/item/food/grown/peas/peas = new(user.drop_location())
	user.put_in_hands(peas)
	to_chat(user, span_notice("You separate [peas] from [src]."))
	loaded_projectile = null
	update_appearance()
