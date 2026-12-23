/obj/item/ammo_casing/shiptest/a357
	name = ".357 bullet casing"
	desc = "A .357 bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "magnum-brass"
	caliber = "Shiptest .357"
	projectile_type = /obj/projectile/bullet/shiptest/a357
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a357

/obj/projectile/bullet/shiptest/a357
	name = ".357 bullet"
	damage = 45
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	stamina = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.4

/obj/item/ammo_box/magazine/shiptest_stack/a357
	name = "handful of .357 rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "magnum-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a357
	max_ammo = 7
	custom_materials = list(/datum/material/iron = 7 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a357/hp
	name = ".357 hollow point bullet casing"
	desc = "A .357 hollow point bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "magnum-brass-hollow"
	caliber = "Shiptest .357"
	projectile_type = /obj/projectile/bullet/shiptest/a357/hp
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a357/hp

/obj/projectile/bullet/shiptest/a357/hp
	name = ".357 hollow point bullet"
	damage = 50
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 0
	ricochet_decay_damage = 0.5
	speed = 1 / 0.45

/obj/item/ammo_box/magazine/shiptest_stack/a357/hp
	name = "handful of .357 hollow point rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "magnum-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/a357/hp
	max_ammo = 7
	custom_materials = list(/datum/material/iron = 7 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a357/match
	name = ".357 match bullet casing"
	desc = "A .357 match bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "magnum-brass"
	caliber = "Shiptest .357"
	projectile_type = /obj/projectile/bullet/shiptest/a357/match
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a357/match

/obj/projectile/bullet/shiptest/a357/match
	name = ".357 match bullet"
	damage = 45
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 140
	ricochet_auto_aim_angle = 50
	ricochet_incidence_leeway = 80
	ricochet_decay_damage = 0.5
	speed = 1 / 0.35

/obj/item/ammo_box/magazine/shiptest_stack/a357/match
	name = "handful of .357 match rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "magnum-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a357/match
	max_ammo = 7
	custom_materials = list(/datum/material/iron = 7 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a357/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "magnum-brass-empty"

/obj/item/storage/box/shiptest_field_ammo/a357
	name = "box of .357 ammo"
	desc = "A box of standard .357 ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "357box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a357
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a357_hp
	name = "box of HP .357 ammo"
	desc = "A box of hollow point .357 ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "357box-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a357/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a357_match
	name = "box of match .357 ammo"
	desc = "A box of match .357 ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "357box-match"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a357/match
	stack_count = 4
