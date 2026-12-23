/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production
	abstract_type = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production
	w_class = WEIGHT_CLASS_NORMAL
	can_suppress = FALSE
	spread = 7
	recoil = 3
	wielded_spread = 5
	show_bolt_icon = TRUE
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/rack_small.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/lock_small.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/drop_small.ogg'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/Initialize(mapload, spawn_without_magazine = FALSE)
	if(spawn_without_magazine)
		spawnwithmagazine = FALSE
	return ..()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/eject_magazine(mob/user, display_message = TRUE, obj/item/ammo_box/magazine/tac_load = null)
	if(tac_load && !istype(tac_load, accepted_magazine_type))
		balloon_alert(user, "[tac_load.name] doesn't fit!")
		return FALSE
	return ..()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm
	parent_type = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production
	abstract_type = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm
	mag_display = FALSE
	icon = 'modular_rimstation/shiptest_weapons/icons/9mm_weapons.dmi'
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/9mm_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/9mm_right.dmi'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol
	abstract_type = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol
	actions_types = list(/datum/action/item_action/toggle_firemode/shiptest)
	burst_size = 3
	burst_delay = 0.1 SECONDS
	// The native cooldown starts at the beginning of the burst.
	fire_delay = 0.6 SECONDS
	wear_minor_threshold = 240
	wear_major_threshold = 720
	wear_maximum = 1200

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	burst_size = 1
	fire_delay = 0.4 SECONDS

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/burst_select()
	if(firing_burst)
		return
	. = ..()
	if(!burst_fire_selection)
		fire_delay = 0.4 SECONDS

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/challenger
	name = "VI PS9 Challenger"
	desc = "A lightweight semi-automatic 9mm pistol constructed largely of polymers. Low price point, forgiving recoil, and generous magazine capacity for its class. Chambered in 9mm."
	icon_state = "challenger"
	inhand_icon_state = "warra_generic"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/challenger
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rattlesnake.ogg'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/challenger/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/champion
	name = "VI PHB Champion"
	desc = "A large, burst-fire machine pistol featuring an impressive recoil compensation assembly, making it substantially more stable and accurate than most machine pistols. Chambered in 9mm."
	icon_state = "champion"
	inhand_icon_state = "champion"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/challenger
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/cm23.ogg'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/champion/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/cm70
	name = "CM-70 machine pistol"
	desc = "A compact machine pistol designed to rapidly fire 3-round bursts. Popular with officers and certain special units, the CM-70 is incredibly dangerous at close range. Chambered in 9mm."
	icon_state = "cm70"
	inhand_icon_state = "clip_generic"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/cm70
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/cm70.ogg'
	spread = 20
	wielded_spread = 8

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake
	name = "MP-84 \"Rattlesnake\""
	desc = "A machine pistol, once used by Syndicate infiltrators and special forces during the ICW. Still used by specialists in former Syndicate factions. Chambered in 9mm."
	icon_state = "rattlesnake"
	inhand_icon_state = "rattlesnake"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/rattlesnake
	mag_display = TRUE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rattlesnake.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert_alt.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert_alt.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release_alt.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release_alt.ogg'
	wear_minor_threshold = 360
	wear_major_threshold = 700
	wear_maximum = 900

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/mauler
	name = "Mauler machine pistol"
	desc = "An automatic machine pistol originating from the Shoal. Impressive volume of fire with high recoil, lackluster armor penetration, and limited magazine size render it difficult to use outside of close quarters. Chambered in 9mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic.dmi'
	icon_state = "mauler_mp"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/frontier_automatic_right.dmi'
	inhand_icon_state = "hp_generic"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/mauler
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_c9mm/mauler/extended
	fire_delay = 0.1 SECONDS
	spread = 30
	wielded_spread = 15
	wielded_recoil = 1
	wear_rate = 2
	wear_minor_threshold = 240
	wear_major_threshold = 720
	wear_maximum = 1200
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/mauler.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/candor_cocked.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/candor_unload.ogg'
	var/has_automatic_fire = TRUE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/mauler/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	if(has_automatic_fire)
		AddComponent(/datum/component/automatic_fire, autofire_shot_delay = fire_delay)

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/mauler/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	var/datum/component/gun_safety/safety = GetComponent(/datum/component/gun_safety/shiptest)
	if(safety?.safety_currently_on)
		return NONE
	return ..()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/mauler/update_overlays()
	. = ..()
	if(istype(magazine, /obj/item/ammo_box/magazine/shiptest_c9mm/mauler/extended))
		. += "mauler_mag_mauler_extended_mag"
