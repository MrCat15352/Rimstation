/obj/item/ammo_casing/shiptest/c38/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "pistol-brass-empty"

/obj/item/ammo_casing/shiptest/c38
	name = ".38 Special bullet casing"
	desc = "A .38 Special bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38
	name = ".38 bullet"
	damage = 20
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38
	name = "stack of .38 Special bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/c38
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/surplus
	name = ".38 surplus bullet casing"
	desc = "A .38 surplus bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/surplus
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/surplus
	pellets = 1
	variance = 0
	wear_modifier = 2

/obj/projectile/bullet/shiptest/game/c38/surplus
	name = ".38 bullet"
	damage = 20
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.45
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/surplus
	name = "stack of .38 surplus bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/surplus
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/match
	name = ".38 match bullet casing"
	desc = "A .38 match bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-rubber"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/match
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/match
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38/match
	name = ".38 match bullet"
	damage = 20
	armour_penetration = -10
	wound_bonus = -20
	embed_falloff_tile = -2
	ricochets_max = 4
	ricochet_chance = 100
	ricochet_auto_aim_angle = 40
	ricochet_incidence_leeway = 50
	ricochet_decay_damage = 1
	speed = 1 / 0.35
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/match
	name = "stack of .38 match bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/match
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/match/bouncy
	name = ".38 rubber bullet casing"
	desc = "A .38 rubber bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-rubber"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/match/bouncy
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/match/bouncy
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38/match/bouncy
	name = ".38 rubber bullet"
	damage = 7
	armour_penetration = -60
	stamina = 28
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 6
	ricochet_chance = 130
	ricochet_incidence_leeway = 70
	ricochet_decay_damage = 0.8
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/match/bouncy
	name = "stack of .38 rubber bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/match/bouncy
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/dumdum
	name = ".38 prism bullet casing"
	desc = "A .38 prism bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-rubber"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/dumdum
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/dumdum
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38/dumdum
	parent_type = /obj/projectile/bullet/c38/dumdum
	name = ".38 prism bullet"
	damage = 20
	armour_penetration = -30
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 0
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/dumdum
	name = "stack of .38 prism bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/dumdum
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/trac
	name = ".38 TRAC bullet casing"
	desc = "A .38 \"TRAC\" bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-tracking"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/trac
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/trac
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38/trac
	name = ".38 tracker"
	damage = 10
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = 0
	ricochets_max = 0
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	shrapnel_type = /obj/item/shrapnel/bullet/shiptest_tracker/c38
	embed_type = /datum/embedding/bullet/shiptest_tracker
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/trac
	name = "stack of .38 TRAC bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-tracking"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/trac
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/hotshot
	name = ".38 hearth bullet casing"
	desc = "A .38 hearth bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-incen"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/hotshot
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/hotshot
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38/hotshot
	parent_type = /obj/projectile/bullet/c38/hotshot
	name = ".38 hearth bullet"
	damage = 20
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 0
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/hotshot
	name = "stack of .38 hearth bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-incen"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/hotshot
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/iceblox
	name = ".38 chilled bullet casing"
	desc = "A .38 chilled bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-surplus"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/iceblox
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/iceblox
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38/iceblox
	parent_type = /obj/projectile/bullet/c38/iceblox
	name = ".38 chilled bullet"
	damage = 20
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 0
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/iceblox
	name = "stack of .38 chilled bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-surplus"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/iceblox
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/ashwine
	name = ".38 hallucinogenic bullet casing"
	desc = "A .38 hallucinogenic bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-ash"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/ashwine
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/ashwine
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38/ashwine
	name = ".38 hallucinogenic bullet"
	damage = 20
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 0
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/ashwine
	name = "stack of .38 hallucinogenic bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-ash"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/ashwine
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/shock
	name = ".38 shock bullet casing"
	desc = "A .38 shock bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-shock"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/shock
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/shock
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38/shock
	name = ".38 shock bullet"
	damage = 20
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 0
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/shock
	name = "stack of .38 shock bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-shock"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/shock
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c38/force
	name = ".38 force bullet casing"
	desc = "A .38 force bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-force"
	caliber = "Shiptest .38"
	projectile_type = /obj/projectile/bullet/shiptest/game/c38/force
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/force
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c38/force
	name = ".38 force bullet"
	damage = 20
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 0
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c38/force
	name = "stack of .38 force bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pistol-brass-force"
	ammo_type = /obj/item/ammo_casing/shiptest/c38/force
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a4570/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "magnum-brass-empty"

/obj/item/ammo_casing/shiptest/a4570
	name = ".45-70 bullet casing"
	desc = "A .45-70 bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "magnum-brass"
	caliber = "Shiptest .45-70"
	projectile_type = /obj/projectile/bullet/shiptest/game/a4570
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a4570
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a4570
	name = ".45-70 bullet"
	damage = 50
	armour_penetration = 20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a4570
	name = "stack of .45-70 bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "magnum-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a4570
	max_ammo = 6
	custom_materials = list(/datum/material/iron = 6 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a4570/match
	name = ".45-70 match bullet casing"
	desc = "A .45-70 match bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "magnum-brass-rubber"
	caliber = "Shiptest .45-70"
	projectile_type = /obj/projectile/bullet/shiptest/game/a4570/match
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a4570/match
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a4570/match
	name = ".45-70 match bullet"
	damage = 45
	armour_penetration = 30
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 8
	ricochet_chance = 140
	ricochet_auto_aim_angle = 50
	ricochet_incidence_leeway = 0
	ricochet_decay_damage = 0.5
	speed = 1 / 0.35
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a4570/match
	name = "stack of .45-70 match bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "magnum-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/a4570/match
	max_ammo = 6
	custom_materials = list(/datum/material/iron = 6 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a4570/hp
	name = ".45-70 hollow point bullet casing"
	desc = "A .45-70 hollow point bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "magnum-brass-hollow"
	caliber = "Shiptest .45-70"
	projectile_type = /obj/projectile/bullet/shiptest/game/a4570/hp
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a4570/hp
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a4570/hp
	name = ".45-70 hollow point bullet"
	damage = 70
	armour_penetration = -10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.45
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a4570/hp
	name = "stack of .45-70 hollow point bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "magnum-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/a4570/hp
	max_ammo = 6
	custom_materials = list(/datum/material/iron = 6 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a4570/explosive
	name = ".45-70 explosive bullet casing"
	desc = "A .45-70 explosive bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "magnum-brass"
	caliber = "Shiptest .45-70"
	projectile_type = /obj/projectile/bullet/shiptest/game/a4570/explosive
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a4570/explosive
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a4570/explosive
	name = ".45-70 explosive bullet"
	damage = 50
	armour_penetration = 20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a4570/explosive
	name = "stack of .45-70 explosive bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "magnum-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a4570/explosive
	max_ammo = 6
	custom_materials = list(/datum/material/iron = 6 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a300/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "rifle-steel-empty"

/obj/item/ammo_casing/shiptest/a300
	name = ".300 Magnum bullet casing"
	desc = "A .300 Magnum bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-steel"
	caliber = "Shiptest a300"
	projectile_type = /obj/projectile/bullet/shiptest/game/a300
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a300
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a300
	name = ".300 Magnum bullet"
	damage = 50
	armour_penetration = 40
	stamina = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.3
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a300
	name = "stack of .300 Magnum bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-steel"
	ammo_type = /obj/item/ammo_casing/shiptest/a300
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a300/trac
	name = ".300 Magnum Trac bullet casing"
	desc = "A .300 Magnum Tracker casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-steel"
	caliber = "Shiptest a300"
	projectile_type = /obj/projectile/bullet/shiptest/game/a300/trac
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a300/trac
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a300/trac
	name = ".300 Tracker"
	damage = 10
	armour_penetration = 0
	stamina = 10
	wound_bonus = -10
	embed_falloff_tile = 0
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.3
	shrapnel_type = /obj/item/shrapnel/bullet/shiptest_tracker/a300
	embed_type = /datum/embedding/bullet/shiptest_tracker
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a300/trac
	name = "stack of .300 Magnum Trac bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-steel"
	ammo_type = /obj/item/ammo_casing/shiptest/a300/trac
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a858/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)

/obj/item/ammo_casing/shiptest/a858
	name = "8x58mm caseless round"
	desc = "A 8x58mm caseless round."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	caliber = "Shiptest a858"
	projectile_type = /obj/projectile/bullet/shiptest/game/a858
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a858
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a858
	name = "8x58mm caseless bullet"
	damage = 45
	armour_penetration = 50
	stamina = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.2
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a858
	name = "stack of 8x58mm caseless round ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/a858
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a858/trac
	name = "8x58mm tracker round"
	desc = "A 8x58mm caseless tracker round."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	caliber = "Shiptest a858"
	projectile_type = /obj/projectile/bullet/shiptest/game/a858/trac
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a858/trac
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a858/trac
	name = "8x58mm tracker"
	damage = 12
	armour_penetration = 0
	stamina = 10
	wound_bonus = -10
	embed_falloff_tile = 0
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.2
	shrapnel_type = /obj/item/shrapnel/bullet/shiptest_tracker/a858
	embed_type = /datum/embedding/bullet/shiptest_tracker
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a858/trac
	name = "stack of 8x58mm tracker round ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/a858/trac
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/p50/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "big-steel-empty"

/obj/item/ammo_casing/shiptest/p50
	name = ".50 BMG bullet casing"
	desc = "A .50 BMG bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "big-steel"
	caliber = "Shiptest .50 BMG"
	projectile_type = /obj/projectile/bullet/shiptest/game/p50
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/p50
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/p50
	parent_type = /obj/projectile/bullet/p50
	name = ".50 BMG bullet"
	damage = 70
	armour_penetration = 60
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	knockdown = 50
	speed = 1 / 0.2
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/p50
	name = "stack of .50 BMG bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "big-steel"
	ammo_type = /obj/item/ammo_casing/shiptest/p50
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/p50/penetrator
	name = ".50 BMG penetrator bullet casing"
	desc = "A .50 BMG penetrator bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "big-steel-ap"
	caliber = "Shiptest .50 BMG"
	projectile_type = /obj/projectile/bullet/shiptest/game/p50/penetrator
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/p50/penetrator
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/p50/penetrator
	parent_type = /obj/projectile/bullet/p50/penetrator
	name = ".50 BMG penetrator round"
	damage = 60
	armour_penetration = 60
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	knockdown = 0
	speed = 1 / 0.2
	dismemberment = 0
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/p50/penetrator
	name = "stack of .50 BMG penetrator bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "big-steel-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/p50/penetrator
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/p50/soporific
	name = ".50 BMG soporific bullet casing"
	desc = "A .50 BMG soporific bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "big-steel-rubber"
	caliber = "Shiptest .50 BMG"
	projectile_type = /obj/projectile/bullet/shiptest/game/p50/soporific
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/p50/soporific
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/p50/soporific
	name = ".50 BMG soporific bullet"
	damage = 0
	armour_penetration = 0
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	knockdown = 0
	speed = 1 / 0.2
	shrapnel_type = null
	embed_type = null
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/p50/soporific
	name = "stack of .50 BMG soporific bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "big-steel-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/p50/soporific
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a556_45/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "rifle-brass-empty"

/obj/item/ammo_casing/shiptest/a556_45
	name = "5.56x45mm bullet casing"
	desc = "A 5.56x45mm bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-brass"
	caliber = "Shiptest 5.56x45mm"
	projectile_type = /obj/projectile/bullet/shiptest/game/a556_45
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_45
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a556_45
	name = "5.56x45mm bullet"
	damage = 25
	armour_penetration = 20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.3
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a556_45
	name = "stack of 5.56x45mm bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_45
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a556_45/a856
	name = "5.56x45mm A856 bullet casing"
	desc = "A 5.56x45mm bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-brass-incen"
	caliber = "Shiptest 5.56x45mm"
	projectile_type = /obj/projectile/bullet/shiptest/game/a556_45/a856
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_45/a856
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a556_45/a856
	name = "5.56x45mm A856 bullet"
	damage = 30
	armour_penetration = 25
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.3
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a556_45/a856
	name = "stack of 5.56x45mm A856 bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-brass-incen"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_45/a856
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a556_45/m903
	name = "5.56x45mm M903 bullet casing"
	desc = "A 5.56x45mm bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-brass-ap"
	caliber = "Shiptest 5.56x45mm"
	projectile_type = /obj/projectile/bullet/shiptest/game/a556_45/m903
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_45/m903
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a556_45/m903
	name = "5.56x45mm M903 bullet"
	damage = 20
	armour_penetration = 40
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.3
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a556_45/m903
	name = "stack of 5.56x45mm M903 bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-brass-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_45/m903
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a556_45/surplus
	name = "5.56x45mm surplus bullet casing"
	desc = "A 5.56x45mm bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-brass-surplus"
	caliber = "Shiptest 5.56x45mm"
	projectile_type = /obj/projectile/bullet/shiptest/game/a556_45/surplus
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_45/surplus
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a556_45/surplus
	name = "5.56x45mm surplus bullet"
	damage = 20
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.3
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a556_45/surplus
	name = "stack of 5.56x45mm surplus bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rifle-brass-surplus"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_45/surplus
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a410/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "backshot_410-empty"

/obj/item/ammo_casing/shiptest/a410
	name = "410mm buckshot casing"
	desc = "Дробь он же бакшот 8 металлических шаров, сняражённых в патрон, урон большой по целям в малой броне и без брони, при средних и больших показателях брони урон ниже. В коробке 75 пуль."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "backshot_410"
	caliber = "Shiptest 410x76mm"
	projectile_type = /obj/projectile/bullet/shiptest/game/a410
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a410
	pellets = 8
	variance = 25
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a410
	name = "buckshot"
	damage = 17
	armour_penetration = -15
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a410
	name = "stack of 410mm buckshot casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "backshot_410"
	ammo_type = /obj/item/ammo_casing/shiptest/a410
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a410/a410_slug
	name = "410mm bullet casing"
	desc = "Жакан - пулевой патрон - slug, повышенный урон по не бронированным целям и немного пониженный по целям в броне. В коробке 65 пуль."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "slug_410"
	caliber = "Shiptest 410x76mm"
	projectile_type = /obj/projectile/bullet/shiptest/game/a410/a410_slug
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a410/a410_slug
	pellets = 1
	variance = 1
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a410/a410_slug
	name = "slug"
	damage = 70
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a410/a410_slug
	name = "stack of 410mm bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "slug_410"
	ammo_type = /obj/item/ammo_casing/shiptest/a410/a410_slug
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a410/a410_flechette
	name = "410mm bullet casing"
	desc = "Флешшет - дротик с повышенной пробиваемостью из-за своей формы, но меньшим уроном, чем пулевой патрон. В коробке 55 пуль."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "flechette_410"
	caliber = "Shiptest 410x76mm"
	projectile_type = /obj/projectile/bullet/shiptest/game/a410/a410_flechette
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a410/a410_flechette
	pellets = 1
	variance = 1
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/a410/a410_flechette
	parent_type = /obj/projectile/bullet/pellet/flechette
	name = "flechette"
	damage = 50
	armour_penetration = 25
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/a410/a410_flechette
	name = "stack of 410mm bullet casing ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "flechette_410"
	ammo_type = /obj/item/ammo_casing/shiptest/a410/a410_flechette
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c556mm/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)

/obj/item/ammo_casing/shiptest/c556mm
	name = "5.56mm HITP caseless round"
	desc = "A 5.56mm HITP caseless round."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	caliber = "Shiptest 5.56mm caseless"
	projectile_type = /obj/projectile/bullet/shiptest/game/c556mm
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c556mm
	name = "5.56mm HITP bullet"
	damage = 20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.3
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c556mm
	name = "stack of 5.56mm HITP caseless round ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/c556mm
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c556mm/surplus
	name = "5.56mm HITP caseless surplus round"
	desc = "A 5.56mm HITP caseless surplus round."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	caliber = "Shiptest 5.56mm caseless"
	projectile_type = /obj/projectile/bullet/shiptest/game/c556mm/surplus
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm/surplus
	pellets = 1
	variance = 0
	wear_modifier = 2

/obj/projectile/bullet/shiptest/game/c556mm/surplus
	name = "5.56mm HITP surplus bullet"
	damage = 20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.35
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c556mm/surplus
	name = "stack of 5.56mm HITP caseless surplus round ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/c556mm/surplus
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c556mm/ap
	name = "5.56mm HITP caseless armor-piercing round"
	desc = "A 5.56mm HITP caseless armor-piercing round."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	caliber = "Shiptest 5.56mm caseless"
	projectile_type = /obj/projectile/bullet/shiptest/game/c556mm/ap
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm/ap
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c556mm/ap
	name = "5.56mm HITP AP bullet"
	damage = 19
	armour_penetration = 20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.25
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c556mm/ap
	name = "stack of 5.56mm HITP caseless armor-piercing round ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/c556mm/ap
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c556mm/hp
	name = "5.56mm HITP caseless hollow point round"
	desc = "A 5.56mm HITP caseless hollow point round."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	caliber = "Shiptest 5.56mm caseless"
	projectile_type = /obj/projectile/bullet/shiptest/game/c556mm/hp
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm/hp
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c556mm/hp
	name = "5.56mm HITP hollow point bullet"
	damage = 30
	armour_penetration = -10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.35
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c556mm/hp
	name = "stack of 5.56mm HITP caseless hollow point round ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/c556mm/hp
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c556mm/rubbershot
	name = "5.56mm HITP caseless rubber round"
	desc = "A 5.56mm HITP caseless rubber round."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	caliber = "Shiptest 5.56mm caseless"
	projectile_type = /obj/projectile/bullet/shiptest/game/c556mm/rubbershot
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm/rubbershot
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c556mm/rubbershot
	name = "5.56mm HITP rubber bullet"
	damage = 5
	armour_penetration = -10
	stamina = 30
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c556mm/rubbershot
	name = "stack of 5.56mm HITP caseless rubber round ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/c556mm/rubbershot
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c47x33mm/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)

/obj/item/ammo_casing/shiptest/c47x33mm
	name = "4.73x33mm caseless round"
	desc = "A 4.73x33mm caseless round."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	caliber = "Shiptest 4.73x33mm caseless"
	projectile_type = /obj/projectile/bullet/shiptest/game/c47x33mm
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c47x33mm
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/c47x33mm
	name = "4.73x33mm bullet"
	damage = 25
	armour_penetration = 20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.3
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/c47x33mm
	name = "stack of 4.73x33mm caseless round ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/c47x33mm
	max_ammo = 12
	custom_materials = list(/datum/material/iron = 12 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "slug-empty"

/obj/item/ammo_casing/shiptest/shotgun
	name = "shotgun slug"
	desc = "A 12-gauge lead slug."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "slug"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun
	pellets = 1
	variance = 0
	wear_modifier = 0.5

/obj/projectile/bullet/shiptest/game/shotgun
	name = "12g shotgun slug"
	damage = 40
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun
	name = "stack of shotgun slug ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "slug"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/buckshot
	name = "buckshot shell"
	desc = "A 12-gauge buckshot shell."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "buckshot"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/buckshot
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/buckshot
	pellets = 8
	variance = 25
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/buckshot
	name = "buckshot pellet"
	damage = 14
	armour_penetration = -15
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/buckshot
	name = "stack of buckshot shell ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "buckshot"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/beanbag
	name = "beanbag slug"
	desc = "A weak beanbag slug for riot control."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "beanbag"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/beanbag
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/beanbag
	pellets = 1
	variance = 0
	wear_modifier = 0.5

/obj/projectile/bullet/shiptest/game/shotgun/beanbag
	parent_type = /obj/projectile/bullet/shotgun_beanbag
	name = "beanbag slug"
	damage = 10
	armour_penetration = -45
	stamina = 60
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/beanbag
	name = "stack of beanbag slug ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "beanbag"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/beanbag
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/rubbershot
	name = "rubber shot"
	desc = "A shotgun casing filled with densely-packed rubber balls, used to incapacitate crowds from a distance."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rubber"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/rubbershot
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/rubbershot
	pellets = 8
	variance = 25
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/rubbershot
	parent_type = /obj/projectile/bullet/pellet/shotgun_rubbershot
	name = "rubbershot pellet"
	damage = 2
	armour_penetration = 25
	stamina = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/rubbershot
	name = "stack of rubber shot ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/rubbershot
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/incendiary
	name = "incendiary slug"
	desc = "An incendiary-coated shotgun slug."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "incendiary"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/incendiary
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/incendiary
	pellets = 1
	variance = 0
	wear_modifier = 0.5

/obj/projectile/bullet/shiptest/game/shotgun/incendiary
	parent_type = /obj/projectile/bullet/incendiary/shotgun
	name = "incendiary slug"
	damage = 25
	armour_penetration = -10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/incendiary
	name = "stack of incendiary slug ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "incendiary"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/incendiary
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/blank
	name = "blank shell"
	desc = "A shell packed with powder but no projectile."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "blank"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/blank
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/blank
	pellets = 1
	variance = 0
	wear_modifier = 0.1

/obj/projectile/bullet/shiptest/game/shotgun/blank
	name = "blank"
	damage = 0
	armour_penetration = -70
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	range = 1
	speed = 1 / 0.5
	damage_type = BRUTE
	stamina = 0
	shrapnel_type = null
	embed_type = null

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/blank
	name = "stack of blank shell ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "blank"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/blank
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/improvised
	name = "surplus buckshot shell"
	desc = "A makeshift shotgun shell with multiple small pellets made out of metal shards."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "improvised"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/improvised
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/improvised
	pellets = 10
	variance = 25
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/improvised
	name = "bullet"
	damage = 6
	armour_penetration = -60
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/improvised
	name = "stack of surplus buckshot shell ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "improvised"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/improvised
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/incapacitate
	name = "custom incapacitating shot"
	desc = "A shotgun casing filled with... something. Used to incapacitate targets."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "bounty"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/incapacitate
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/incapacitate
	variance = 25
	wear_modifier = 0.5

/obj/projectile/bullet/shiptest/game/shotgun/incapacitate
	name = "incapacitating pellet"
	damage = 1
	armour_penetration = 45
	stamina = 6
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/incapacitate
	name = "stack of custom incapacitating shot ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "bounty"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/incapacitate
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/stunslug
	name = "taser slug"
	desc = "A stunning taser slug."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "taser"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/stunslug
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/stunslug
	pellets = 1
	variance = 0
	wear_modifier = 0.5

/obj/projectile/bullet/shiptest/game/shotgun/stunslug
	parent_type = /obj/projectile/bullet/shotgun_stunslug
	name = "stunslug"
	damage = 5
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	range = 7
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/stunslug
	name = "stack of taser slug ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "taser"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/stunslug
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/dragonsbreath
	name = "dragonsbreath shell"
	desc = "A shotgun shell which fires a spread of incendiary pellets."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "dragonsbreath"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/dragonsbreath
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/dragonsbreath
	pellets = 8
	variance = 45
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/dragonsbreath
	parent_type = /obj/projectile/bullet/incendiary/shotgun/dragonsbreath
	name = "dragonsbreath pellet"
	damage = 8
	armour_penetration = -35
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/dragonsbreath
	name = "stack of dragonsbreath shell ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "dragonsbreath"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/dragonsbreath
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/meteorslug
	name = "meteorslug shell"
	desc = "A shotgun shell rigged with CMC technology, which launches a massive slug when fired."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "meteor"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/meteorslug
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/meteorslug
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/meteorslug
	parent_type = /obj/projectile/bullet/cannonball/meteorslug
	name = "meteorslug"
	damage = 30
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	knockdown = 80
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/meteorslug
	name = "stack of meteorslug shell ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "meteor"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/meteorslug
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/frag12
	name = "FRAG-12 slug"
	desc = "A high explosive breaching round for a 12 gauge shotgun."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "frag12"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/frag12
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/frag12
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/frag12
	parent_type = /obj/projectile/bullet/shotgun_frag12
	name = "frag12 slug"
	damage = 25
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/frag12
	name = "stack of FRAG-12 slug ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "frag12"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/frag12
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/ion
	name = "ion shell"
	desc = "An advanced shotgun shell which uses a micro laser to focus the effects of an EMP reaction to produce an effect similar to a standard ion rifle.  The more uncontrolled nature of the reaction causes the pulse to spread into multiple individually weaker bolts."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "ion"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/ion
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/ion
	pellets = 8
	variance = 25
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/ion
	parent_type = /obj/projectile/ion/weak
	name = "ion bolt"
	damage = 10
	damage_type = BURN

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/ion
	name = "stack of ion shell ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "ion"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/ion
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/laserscatter
	name = "scatter plasma shell"
	desc = "An advanced shotgun shell that uses a micro laser to replicate the effects of an EP weapon in a ballistic package."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "laser"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/laserscatter
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/laserscatter
	pellets = 6
	variance = 25
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/laserscatter
	name = "laser"
	damage = 20
	armour_penetration = -10
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	speed = 1 / 0.3
	damage_type = BURN

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/laserscatter
	name = "stack of scatter plasma shell ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "laser"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/laserscatter
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/pulseslug
	name = "pulse slug"
	desc = "A delicate device which can be loaded into a shotgun. The primer acts as a button which triggers the gain medium and fires a powerful  energy blast. While the heat and power drain limit it to one use, it can still allow an operator to engage targets that ballistic ammunition  would have difficulty with."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pulse"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/pulseslug
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/pulseslug
	pellets = 1
	variance = 0
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/pulseslug
	parent_type = /obj/projectile/beam/pulse/shotgun
	name = "pulse"
	damage = 40
	armour_penetration = -5
	wound_bonus = -20
	ricochets_max = 50
	ricochet_chance = 90
	damage_type = BURN

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/pulseslug
	name = "stack of pulse slug ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "pulse"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/pulseslug
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/buckshot/twobore
	name = "two-bore shell"
	desc = "A massive fucking two-bore shell."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "buckshot"
	caliber = "Shiptest twobore"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/buckshot/twobore
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/buckshot/twobore
	pellets = 6
	variance = 20
	wear_modifier = 1

/obj/projectile/bullet/shiptest/game/shotgun/buckshot/twobore
	name = "two-bore pellet"
	damage = 30
	armour_penetration = 5
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/buckshot/twobore
	name = "stack of two-bore shell ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "buckshot"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot/twobore
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/shotgun/bof
	name = "fauna-hunting buckshot shell"
	desc = "An anti-fauna buckshot shell for exotic hunting."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "bof"
	caliber = "Shiptest 12ga"
	projectile_type = /obj/projectile/bullet/shiptest/game/shotgun/bof
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/bof
	pellets = 5
	variance = 20
	wear_modifier = 0.5

/obj/projectile/bullet/shiptest/game/shotgun/bof
	name = "bof pellet"
	damage = 8
	armour_penetration = -10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5
	damage_type = BRUTE

/obj/item/ammo_box/magazine/shiptest_stack/shotgun/bof
	name = "stack of fauna-hunting buckshot shell ammo"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_casings_32_32.dmi'
	icon_state = "bof"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/bof
	max_ammo = 8
	custom_materials = list(/datum/material/iron = 8 * SMALL_MATERIAL_AMOUNT)

/obj/item/shrapnel/bullet/shiptest_tracker/c38
	name = ".38 Tracker"

/obj/item/shrapnel/bullet/shiptest_tracker/a300
	name = ".300 Tracker"

/obj/item/shrapnel/bullet/shiptest_tracker/a858
	name = "8x58mm Tracker"

/obj/item/storage/box/shiptest_field_ammo/a4570
	name = "box of .45-70 ammo"
	desc = "A box of top grade .45-70 ammo. These rounds do significant damage with average performance against armor."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "4570"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a4570
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a4570_match
	name = "box of match .45-70 ammo"
	desc = "A 12-round ammo box for .45-70 revolvers. These match rounds travel faster, perform better against armor, and can ricochet off targets."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "4570-match"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a4570/match
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a4570_hp
	name = "box of HP .45-70 ammo"
	desc = "A 12-round ammo box for .45-70 revolvers. These hollow point rounds do legendary damage against soft targets, but are nearly ineffective against armored ones."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "4570-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a4570/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a4570_explosive
	name = "box of explosive .45-70 ammo"
	desc = "A 12-round ammo box for .45-70 revolvers. These explosive rounds contain a small explosive charge that detonates on impact, creating large wounds and potentially removing limbs."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "4570-explosive"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a4570/explosive
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c38
	name = "box of .38 ammo"
	desc = "A box of standard .38 Special ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "38box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c38_surplus
	name = "box of surplus .38 ammo"
	desc = "A box of low-quality .38 Special ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "38box-surplus"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/surplus
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c38_hotshot
	name = "box of .38 hearth ammo"
	desc = "An unorthodox .38 Special cartridge infused with hearthflame. Catches the target on fire."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "38hotshot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/hotshot
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c38_iceblox
	name = "box of .38 chilled ammo"
	desc = "An unorthodox .38 Special cartridge infused with wine of ice. Chills the target, slowing them down."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "38iceblox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c38/iceblox
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a12g_buckshot
	name = "box of 12ga buckshot"
	desc = "A box of 12-gauge buckshot shells, devastating at close range."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-buckshot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/buckshot
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a12g_slug
	name = "box of 12ga slugs"
	desc = "A box of 12-gauge slugs, for improved accuracy and penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-slug"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a12g_beanbag
	name = "box of 12ga beanbags"
	desc = "A box of 12-gauge beanbag shells, for incapacitating targets."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-beanbag"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/beanbag
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a12g_rubbershot
	name = "box of 12ga rubbershot"
	desc = "A box of 12-gauge rubbershot shells, designed for riot control."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/rubbershot
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a12g_blank
	name = "box of 12ga blanks"
	desc = "A box of 12-gauge blank shells, designed for training."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-slug"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/blank
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/pulseslug
	name = "box of 12ga pulse slugs"
	desc = "A box of 12-gauge pulse shells, designed for increased accuracy and destruction."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-pulse"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/pulseslug
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a12g_scatter
	name = "box of scatter laser shells"
	desc = "A box of 12-gauge scatter laser shells, designed for delivering laser projectiles at a high velocity."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-scatter"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/laserscatter
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a12g_ion
	name = "box of ion shells"
	desc = "A box of 12-gauge ion shells, designed for delivering an electromagnetic payload."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-ion"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/ion
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a12g_incen
	name = "box of incendiary shells"
	desc = "A box of 12-gauge incendiary shells, designed for catching targets on fire at the expense of damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-incen"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/incendiary
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a12g_dragonsbreath
	name = "box of dragonsbreath shells"
	desc = "A box of 12-gauge incendiary shells, designed for shooting streams of incendiary pellets. Very hazardous."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "12gbox-dragon"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun/dragonsbreath
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c556mm
	name = "box of 5.56mm HITP caseless ammo"
	desc = "A box of 5.56mm HITP caseless ammo, a SolGov standard."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "556mmHITPbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c556mm_surplus
	name = "box of surplus 5.56mm HITP caseless ammo"
	desc = "A box of low-quality 5.56mm HITP caseless ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "556mmHITPbox-surplus"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm/surplus
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c556mm_ap
	name = "box of AP 5.56mm HITP caseless ammo"
	desc = "A box of 5.56mm HITP caseless armor-piercing ammo, designed to penetrate through armor at the cost of total damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "556mmHITPbox-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm/ap
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c556mm_hp
	name = "box of HP 5.56mm HITP caseless ammo"
	desc = "A box of 5.56mm HITP caseless hollow point ammo, designed to cause massive tissue damage at the cost of armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "556mmHITPbox-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c556mm_rubber
	name = "box of rubber 5.56mm HITP caseless ammo"
	desc = "A box of 5.56mm HITP caseless rubbershot ammo, designed to disable targets without causing serious damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "556mmHITPbox-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c556mm/rubbershot
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a50box
	name = "box of .50BMG ammo"
	desc = "A box of standard .50BMG ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "a50box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/p50
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a858
	name = "box of 8x58mm caseless ammo"
	desc = "A box of 8x58mm caseless rounds."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "8x58mmbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a858
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a300
	name = "box of .300 magnum ammo"
	desc = "A box of standard .300 Magnum ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "300box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a300
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a300/trac
	name = "box of .300 trac ammo"
	desc = "A box of standard .300 Magnum ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_ammo_boxes.dmi'
	icon_state = "300box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a300/trac
	stack_count = 2

/obj/item/ammo_box/rocket/shiptest_hedp
	name = "box of 84mm HEDP rockets"
	ammo_type = /obj/item/ammo_casing/rocket/heap
