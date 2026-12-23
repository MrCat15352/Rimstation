// Conventional .38 and .32 revolver ammunition uses the ballistic soundbanks.
// The hardlight/laser casings below intentionally remain unconfigured.
/obj/item/ammo_casing/c38
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_38
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_38_suppressed

// Nanotrasen's Murphy 9mm casing is conventional powder-driven ammunition.
/obj/item/ammo_casing/security
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_9mm
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_9mm_suppressed

/obj/item/ammo_casing/caseless/c22hl
	caliber = ENERGY
	projectile_type = /obj/projectile/bullet/c22hl

/obj/item/ammo_casing/caseless/c22hl/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)

/obj/item/ammo_casing/caseless/c22hl/Moved(atom/old_loc, movement_dir, forced, list/old_locs, momentum_change = TRUE)
	. = ..()
	if(isturf(loc))
		qdel(src)

/obj/projectile/bullet/c22hl //.22 HL
	name = "hardlight beam"
	icon = 'modular_zubbers/icons/obj/weapons/guns/projectiles.dmi'
	icon_state = "disabler_bullet"
	armor_flag = ENERGY
	damage = 1 //ouch ouch my skin ouchie
	damage_type = BURN
	speed = 1.3
	sharpness = NONE
	embed_type = null
	shrapnel_type = null
	stamina = 25

/obj/item/ammo_casing/caseless/c22ls
	caliber = LASER
	projectile_type = /obj/projectile/bullet/c22ls

/obj/item/ammo_casing/caseless/c22ls/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)

/obj/item/ammo_casing/caseless/c22ls/Moved(atom/old_loc, movement_dir, forced, list/old_locs, momentum_change = TRUE)
	. = ..()
	if(isturf(loc))
		qdel(src)

/obj/projectile/bullet/c22ls //.22LS
	name = "laser beam"
	icon = 'modular_zubbers/icons/obj/weapons/guns/projectiles.dmi'
	icon_state = "disabler_bullet"
	armor_flag = LASER
	damage = 20
	damage_type = BURN
	speed = 1.3
	color = "#ff0000"
	wound_bonus = -15
	exposed_wound_bonus = 5
	embed_type = null
	shrapnel_type = null

/obj/item/ntusp_conversion_kit
	name = "NT22-HCS conversion kit"
	desc = "A standard conversion kit for use in converting NT22-HCS magazines to be more lethal or less lethal."
	icon = 'modular_zubbers/icons/obj/weapons/guns/usp_modkit.dmi'
	icon_state = "modkit_ntusp"
	w_class = WEIGHT_CLASS_TINY

/obj/item/ammo_box/magazine/recharge/ntusp/attackby(obj/item/A, mob/user)
	if(istype(A, /obj/item/ntusp_conversion_kit))
		to_chat(user, span_danger("[A] makes a whirring sound as it modifies \the [src]'s lens to fabricate more lethal rounds."))
		new /obj/item/ammo_box/magazine/recharge/ntusp/laser/empty(get_turf(src)) // you thought you were getting free bullets?
		qdel(src)
	else
		return ..()

/obj/item/ammo_box/magazine/recharge/ntusp/laser/attackby(obj/item/A, mob/user)
	if(istype(A, /obj/item/ntusp_conversion_kit))
		to_chat(user, span_notice("[A] makes a whirring sound as it modifies \the [src]'s lens to fabricate less lethal rounds."))
		new /obj/item/ammo_box/magazine/recharge/ntusp/empty(get_turf(src))
		qdel(src)
	else
		return ..()

/obj/item/gun/ballistic/automatic/pistol/ntusp/update_icon()
	icon_state = initial(icon_state)
	if(istype(magazine, /obj/item/ammo_box/magazine/recharge/ntusp/laser))
		icon_state = "ntusp-l"
	..()

// .32 revolver ammunition has a lighter report than the parent .38 load.
/datum/acoustic_soundbank/soundbank_32
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_urban_town_close_01.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/tail_urban_town_mid_04.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_indoors_small_close_06.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/noise_field_close_end_02.ogg',
	)
	tail_volume = 21
	tail_range = 2
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/datum/acoustic_soundbank/soundbank_32_suppressed
	room_tails = list(
		"middle" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"reflective" = 'sound/weapons/gun/acoustic_tails/reflection_sniper_02.ogg',
		"large" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
		"tunnel" = 'sound/weapons/gun/acoustic_tails/noise_field_mid_end_02.ogg',
		"dull" = 'sound/weapons/gun/acoustic_tails/tail_suppressed_sniper_01.ogg',
		"open_space" = 'sound/weapons/gun/acoustic_tails/sniper_core_distant_outside_03.ogg',
	)
	tail_volume = 15
	tail_range = 1
	tail_acoustic_profile = /datum/acoustic_event_profile/weapon_tail

/obj/item/ammo_casing/c38/c32 //They will never know
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_32
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_32_suppressed
	name = ".32 bullet casing"
	desc = "A .32 bullet casing."
	projectile_type = /obj/projectile/bullet/c38/c32
	caliber = CALIBER_32

/obj/item/ammo_casing/c38/c32/spent
	projectile_type = null

/obj/projectile/bullet/c38/c32
	name = ".32 bullet"
