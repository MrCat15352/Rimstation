/obj/item/gun/ballistic/automatic/shiptest_hydra
	parent_type = /obj/item/gun/ballistic/automatic/shiptest_smg
	name = "SMR-80 \"Hydra\""
	desc = "Scarborough Arms' modular assault rifle platform in its lightweight configuration. Chambered in 5.56x42mm CLIP."
	icon = 'modular_rimstation/shiptest_weapons/icons/hydra.dmi'
	icon_state = "hydra"
	mag_display = FALSE // The Hydra builds its own magazine and witness windows.
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/hydra_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/hydra_right.dmi'
	inhand_icon_state = "hydra"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/hydra_worn.dmi'
	worn_icon_state = "hydra"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_hydra
	bolt_type = BOLT_TYPE_STANDARD
	weapon_weight = WEAPON_MEDIUM
	can_suppress = FALSE
	light_range = 2
	fire_delay = 0.18 SECONDS
	spread = 8
	wielded_spread = 1
	wield_delay = 0.8 SECONDS
	grip_slowdown = 0.45
	recoil_backtime_multiplier = 2
	scope_component_type = /datum/component/scope/shiptest_hydra
	wear_minor_threshold = 300
	wear_major_threshold = 700
	wear_maximum = 900
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/hydra.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/ar_cock.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/m16_reload.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/m16_reload.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/m16_unload.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/m16_unload.ogg'
	var/allow_large_magazines = TRUE
	/// The launcher and the seclite occupy the same rail.
	var/obj/item/shiptest_hydra_launcher/rail_launcher

/obj/item/gun/ballistic/automatic/shiptest_hydra/can_accept_magazine(obj/item/ammo_box/magazine/new_magazine)
	return ..() && (allow_large_magazines || (!istype(new_magazine, /obj/item/ammo_box/magazine/shiptest_hydra/extended) && !istype(new_magazine, /obj/item/ammo_box/magazine/shiptest_hydra/casket)))

/obj/item/gun/ballistic/automatic/shiptest_hydra/update_overlays()
	. = ..()
	var/obj/item/ammo_box/magazine/shiptest_hydra/hydra_magazine = magazine
	if(istype(hydra_magazine))
		var/magazine_overlay = "hydra_mag_[hydra_magazine.base_icon_state]"
		. += magazine_overlay
		var/fill = min(100, round(100 * get_ammo() / hydra_magazine.max_ammo, 20))
		if(hydra_magazine.first_witness_window && fill >= hydra_magazine.first_witness_window)
			. += "[magazine_overlay]_[fill]"
	if(rail_launcher)
		var/mutable_appearance/launcher_overlay = mutable_appearance(rail_launcher.icon, "glauncher-attached")
		position_shiptest_module(launcher_overlay, "rail", 1, 4)
		. += launcher_overlay

/obj/item/gun/ballistic/automatic/shiptest_hydra/add_bayonet_point()
	AddComponent(/datum/component/bayonet_attachable, offset_x = 41, offset_y = 16)

/obj/item/gun/ballistic/automatic/shiptest_hydra/add_seclight_point()
	AddComponent(/datum/component/seclite_attachable, light_overlay_icon = 'icons/obj/weapons/guns/flashlights.dmi', light_overlay = "flight", overlay_x = 29, overlay_y = 14)

/obj/item/gun/ballistic/automatic/shiptest_hydra/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_hydra/indie
	name = "Hydra-80"
	desc = "A dated semi-automatic variant of Scarborough Arms' Hydra. Accepts standard and short magazines. Chambered in 5.56x42mm CLIP."
	icon_state = "hydra_80"
	inhand_icon_state = "hydra_80"
	worn_icon_state = "hydra_80"
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_hydra/small
	allow_large_magazines = FALSE
	actions_types = list()
	spread = 10
	wielded_spread = 3

/obj/item/gun/ballistic/automatic/shiptest_hydra/indie/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/shiptest_hydra/lmg
	name = "SAW-80 \"Hydra\""
	desc = "Scarborough Arms' Hydra platform configured for sustained fire, with heavier components and a large muzzle brake. Chambered in 5.56x42mm CLIP."
	icon_state = "hydra_lmg"
	inhand_icon_state = "hydra_lmg"
	worn_icon_state = "hydra_lmg"
	starts_automatic = TRUE
	// The native automatic-fire subsystem advances once per decisecond.
	fire_delay = 0.1 SECONDS
	spread = 25
	wielded_spread = 7
	recoil = 4
	wielded_recoil = 2
	wield_delay = 0.9 SECONDS
	grip_slowdown = 0.7

/obj/item/gun/ballistic/automatic/shiptest_hydra/lmg/add_bayonet_point()
	AddComponent(/datum/component/bayonet_attachable, offset_x = 47, offset_y = 18)

/obj/item/gun/ballistic/automatic/shiptest_hydra/lmg/extended
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_hydra/extended

/obj/item/gun/ballistic/automatic/shiptest_hydra/lmg/casket_mag
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_hydra/casket

/obj/item/gun/ballistic/automatic/shiptest_hydra/dmr
	name = "SBR-80 \"Hydra\""
	desc = "Scarborough Arms' Hydra platform configured as a marksman rifle, with an extended barrel, a scope and a two-shot burst mode. Chambered in 5.56x42mm CLIP."
	icon_state = "hydra_dmr"
	inhand_icon_state = "hydra_dmr"
	worn_icon_state = "hydra_dmr"
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_hydra/small
	allow_large_magazines = FALSE
	actions_types = list(/datum/action/item_action/toggle_firemode/shiptest)
	burst_size = 2
	burst_delay = 0.1 SECONDS
	// In Rimstation the cooldown is counted from the first shot of the burst.
	fire_delay = 0.28 SECONDS
	spread = 12
	wielded_spread = 0
	wield_delay = 0.85 SECONDS
	grip_slowdown = 0.6
	aim_zoom_tiles = 6
	shiptest_integrated_scope = TRUE

/obj/item/gun/ballistic/automatic/shiptest_hydra/dmr/Initialize(mapload, spawn_without_magazine = FALSE)
	. = ..()
	burst_size = 1
	fire_delay = 0.18 SECONDS

/obj/item/gun/ballistic/automatic/shiptest_hydra/dmr/burst_select()
	if(firing_burst)
		return
	. = ..()
	if(!burst_fire_selection)
		fire_delay = 0.18 SECONDS

/obj/item/gun/ballistic/automatic/shiptest_hydra/dmr/empty
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_hydra/small/empty

/datum/movespeed_modifier/shiptest_hydra_aim
	multiplicative_slowdown = 0.3

/datum/component/scope/shiptest_hydra
	parent_type = /datum/component/scope/shiptest_smg
	aim_movespeed_modifier = /datum/movespeed_modifier/shiptest_hydra_aim

/obj/item/storage/toolbox/guncase/shiptest_ballistic/hydra
	name = "SMR-80 Hydra gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_hydra
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_hydra/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/hydra/indie
	name = "Hydra-80 gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_hydra/indie
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_hydra/small/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/hydra/lmg
	name = "SAW-80 Hydra gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_hydra/lmg
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_hydra/extended/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/hydra/dmr
	name = "SBR-80 Hydra gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_hydra/dmr
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_hydra/small/empty
